using Microsoft.Data.Sqlite;
using TaoLive.Contracts;

namespace TaoLive.Data;

/// <summary>EpgRepository：epg_programs 节目单。UNIQUE(channel_id,start_time,title) 去重；ReplaceChannel 含滚动清理。</summary>
public sealed class EpgRepository(Db db) : IEpgRepository
{
    private const string Col = "epg_id,channel_id,start_time,end_time,title,description,updated_at";

    public async Task<IReadOnlyList<EpgEntity>> GetByChannelAsync(long channelId, DateTime from, DateTime to, CancellationToken ct)
        => await db.WriteAsync(c =>
        {
            using var cmd = c.CreateCommand();
            cmd.CommandText = $"SELECT {Col} FROM epg_programs WHERE channel_id=@ch AND start_time >= @from AND start_time < @to ORDER BY start_time";
            cmd.Parameters.AddWithValue("@ch", channelId);
            cmd.Parameters.AddWithValue("@from", DbMapping.ToIso(from)!);
            cmd.Parameters.AddWithValue("@to", DbMapping.ToIso(to)!);
            return ReadList(cmd);
        }, ct);

    public async Task<EpgEntity?> GetCurrentAsync(long channelId, DateTime now, CancellationToken ct)
        => await db.WriteAsync(c =>
        {
            using var cmd = c.CreateCommand();
            cmd.CommandText = $"SELECT {Col} FROM epg_programs WHERE channel_id=@ch AND start_time <= @now AND end_time > @now ORDER BY start_time LIMIT 1";
            cmd.Parameters.AddWithValue("@ch", channelId);
            cmd.Parameters.AddWithValue("@now", DbMapping.ToIso(now)!);
            using var r = cmd.ExecuteReader();
            return r.Read() ? Map(r) : null;
        }, ct);

    public Task ReplaceChannelAsync(long channelId, IReadOnlyList<EpgEntity> programs, CancellationToken ct)
        => db.WriteAsync(c =>
        {
            // 整频道替换（幂等）：先清该频道，再批量插入；随后滚动清理——仅保留当前时刻之后及最近 24 小时内条目。
            using var tx = c.BeginTransaction();
            using (var del = c.CreateCommand())
            {
                del.Transaction = tx;
                del.CommandText = "DELETE FROM epg_programs WHERE channel_id=@ch";
                del.Parameters.AddWithValue("@ch", channelId);
                del.ExecuteNonQuery();
            }
            foreach (var e in programs)
            {
                using var cmd = c.CreateCommand();
                cmd.Transaction = tx;
                cmd.CommandText = @"INSERT OR IGNORE INTO epg_programs(channel_id,start_time,end_time,title,description,updated_at)
VALUES(@ch,@st,@et,@title,@desc,@up)";
                cmd.Parameters.AddWithValue("@ch", channelId);
                cmd.Parameters.AddWithValue("@st", e.StartTime);
                cmd.Parameters.AddWithValue("@et", e.EndTime);
                cmd.Parameters.AddWithValue("@title", e.Title);
                cmd.Parameters.AddWithValue("@desc", (object?)e.Description ?? DBNull.Value);
                cmd.Parameters.AddWithValue("@up", string.IsNullOrEmpty(e.UpdatedAt) ? DbMapping.NowIso() : e.UpdatedAt);
                cmd.ExecuteNonQuery();
            }
            using (var clean = c.CreateCommand())
            {
                clean.Transaction = tx;
                clean.CommandText = @"DELETE FROM epg_programs WHERE channel_id=@ch AND (end_time < @cutoff OR start_time > @horizon)";
                clean.Parameters.AddWithValue("@ch", channelId);
                clean.Parameters.AddWithValue("@cutoff", DbMapping.ToIso(DateTime.UtcNow.AddHours(-24))!);
                clean.Parameters.AddWithValue("@horizon", DbMapping.ToIso(DateTime.UtcNow.AddDays(7))!);
                clean.ExecuteNonQuery();
            }
            tx.Commit();
        }, ct);

    internal static EpgEntity Map(SqliteDataReader r) => new()
    {
        EpgId = r.GetInt64(0),
        ChannelId = r.GetInt64(1),
        StartTime = r.GetString(2),
        EndTime = r.GetString(3),
        Title = r.GetString(4),
        Description = r.IsDBNull(5) ? null : r.GetString(5),
        UpdatedAt = r.GetString(6),
    };

    internal static IReadOnlyList<EpgEntity> ReadList(SqliteCommand cmd)
    {
        using var r = cmd.ExecuteReader();
        List<EpgEntity> list = [];
        while (r.Read()) list.Add(Map(r));
        return list;
    }
}
