using Microsoft.Data.Sqlite;
using TaoLive.Contracts;

namespace TaoLive.Data;

/// <summary>ChannelRepository：channels 表 CRUD。内置频道只停用不删（SetEnabledAsync）。</summary>
public sealed class ChannelRepository(Db db) : IChannelRepository
{
    public async Task<ChannelEntity?> GetByIdAsync(long channelId, CancellationToken ct)
    {
        return await db.WriteAsync(c =>
        {
            using var cmd = c.CreateCommand();
            cmd.CommandText = "SELECT channel_id,name,short_name,category,logo_path,origin,sort_order,enabled,created_at,updated_at FROM channels WHERE channel_id=@id";
            cmd.Parameters.AddWithValue("@id", channelId);
            using var r = cmd.ExecuteReader();
            return r.Read() ? Map(r) : null;
        }, ct);
    }

    public async Task<IReadOnlyList<ChannelEntity>> GetByCategoryAsync(string category, CancellationToken ct)
    {
        return await db.WriteAsync(c =>
        {
            using var cmd = c.CreateCommand();
            cmd.CommandText = "SELECT channel_id,name,short_name,category,logo_path,origin,sort_order,enabled,created_at,updated_at FROM channels WHERE category=@cat ORDER BY sort_order,channel_id";
            cmd.Parameters.AddWithValue("@cat", category);
            return ReadList(cmd);
        }, ct);
    }

    public async Task<ChannelEntity?> FindByNameAsync(string normalizedName, CancellationToken ct)
    {
        return await db.WriteAsync(c =>
        {
            using var cmd = c.CreateCommand();
            cmd.CommandText = "SELECT channel_id,name,short_name,category,logo_path,origin,sort_order,enabled,created_at,updated_at FROM channels WHERE name=@n COLLATE NOCASE LIMIT 1";
            cmd.Parameters.AddWithValue("@n", normalizedName);
            using var r = cmd.ExecuteReader();
            return r.Read() ? Map(r) : null;
        }, ct);
    }

    public async Task<IReadOnlyList<ChannelEntity>> GetPageAsync(int offset, int limit, CancellationToken ct)
    {
        return await db.WriteAsync(c =>
        {
            using var cmd = c.CreateCommand();
            cmd.CommandText = "SELECT channel_id,name,short_name,category,logo_path,origin,sort_order,enabled,created_at,updated_at FROM channels WHERE enabled=1 ORDER BY sort_order,channel_id LIMIT @l OFFSET @o";
            cmd.Parameters.AddWithValue("@l", limit);
            cmd.Parameters.AddWithValue("@o", offset);
            return ReadList(cmd);
        }, ct);
    }

    public async Task<long> InsertAsync(ChannelEntity e, CancellationToken ct)
    {
        return await db.WriteAsync(c =>
        {
            using var cmd = c.CreateCommand();
            cmd.CommandText = @"INSERT INTO channels(name,short_name,category,logo_path,origin,sort_order,enabled,created_at,updated_at)
VALUES(@name,@short,@cat,@logo,@origin,@sort,@enabled,@created,@updated); SELECT last_insert_rowid();";
            cmd.Parameters.AddWithValue("@name", e.Name);
            cmd.Parameters.AddWithValue("@short", (object?)e.ShortName ?? DBNull.Value);
            cmd.Parameters.AddWithValue("@cat", e.Category);
            cmd.Parameters.AddWithValue("@logo", (object?)e.LogoPath ?? DBNull.Value);
            cmd.Parameters.AddWithValue("@origin", e.Origin);
            cmd.Parameters.AddWithValue("@sort", e.SortOrder);
            cmd.Parameters.AddWithValue("@enabled", e.Enabled ? 1 : 0);
            cmd.Parameters.AddWithValue("@created", string.IsNullOrEmpty(e.CreatedAt) ? DbMapping.NowIso() : e.CreatedAt);
            cmd.Parameters.AddWithValue("@updated", string.IsNullOrEmpty(e.UpdatedAt) ? DbMapping.NowIso() : e.UpdatedAt);
            return (long)cmd.ExecuteScalar()!;
        }, ct);
    }

    public Task UpdateAsync(ChannelEntity e, CancellationToken ct)
        => db.WriteAsync(c =>
        {
            using var cmd = c.CreateCommand();
            cmd.CommandText = @"UPDATE channels SET name=@name,short_name=@short,category=@cat,logo_path=@logo,origin=@origin,sort_order=@sort,enabled=@enabled,updated_at=@updated WHERE channel_id=@id";
            cmd.Parameters.AddWithValue("@id", e.ChannelId);
            cmd.Parameters.AddWithValue("@name", e.Name);
            cmd.Parameters.AddWithValue("@short", (object?)e.ShortName ?? DBNull.Value);
            cmd.Parameters.AddWithValue("@cat", e.Category);
            cmd.Parameters.AddWithValue("@logo", (object?)e.LogoPath ?? DBNull.Value);
            cmd.Parameters.AddWithValue("@origin", e.Origin);
            cmd.Parameters.AddWithValue("@sort", e.SortOrder);
            cmd.Parameters.AddWithValue("@enabled", e.Enabled ? 1 : 0);
            cmd.Parameters.AddWithValue("@updated", DbMapping.NowIso());
            cmd.ExecuteNonQuery();
        }, ct);

    public Task SetEnabledAsync(long channelId, bool enabled, CancellationToken ct)
        => db.WriteAsync(c =>
        {
            using var cmd = c.CreateCommand();
            cmd.CommandText = "UPDATE channels SET enabled=@en,updated_at=@u WHERE channel_id=@id";
            cmd.Parameters.AddWithValue("@en", enabled ? 1 : 0);
            cmd.Parameters.AddWithValue("@u", DbMapping.NowIso());
            cmd.Parameters.AddWithValue("@id", channelId);
            cmd.ExecuteNonQuery();
        }, ct);

    internal static ChannelEntity Map(SqliteDataReader r) => new()
    {
        ChannelId = r.GetInt64(0),
        Name = r.GetString(1),
        ShortName = r.IsDBNull(2) ? null : r.GetString(2),
        Category = r.GetString(3),
        LogoPath = r.IsDBNull(4) ? null : r.GetString(4),
        Origin = r.GetString(5),
        SortOrder = r.GetInt32(6),
        Enabled = r.GetInt64(7) != 0,
        CreatedAt = r.GetString(8),
        UpdatedAt = r.GetString(9),
    };

    internal static IReadOnlyList<ChannelEntity> ReadList(SqliteCommand cmd)
    {
        using var r = cmd.ExecuteReader();
        List<ChannelEntity> list = [];
        while (r.Read()) list.Add(Map(r));
        return list;
    }
}
