using Microsoft.Data.Sqlite;
using TaoLive.Contracts;

namespace TaoLive.Data;

/// <summary>
/// DatabaseInitializer：启动完整性检查（quick_check）、损坏备份后重建、灌内置种子（幂等）。
/// 设计口径（4.6/4.8）：损坏则备份后重建 → 内置频道数据重新灌入 → 收藏/设置如实丢失并告知。
/// </summary>
public sealed class DatabaseInitializer(Db db, string dbPath, string? seedFilePath = null) : IDatabaseInitializer
{
    private const string SchemaResourceName = "TaoLive.Data.Schema.sql";

    public async Task<bool> EnsureDatabaseAsync(CancellationToken ct)
    {
        var isNew = !File.Exists(dbPath);
        if (isNew)
        {
            await ApplySchemaAsync(ct);
            return true;
        }

        var healthy = await QuickCheckAsync(ct);
        if (healthy) return false;

        // 损坏：备份后重建（备份文件名带时间戳，不覆盖旧备份）。
        var backup = dbPath + ".corrupt-" + DateTime.UtcNow.ToString("yyyyMMddHHmmss");
        try { File.Move(dbPath, backup); } catch (IOException) { File.Delete(dbPath); }
        // WAL 残留一并清掉，防旧损坏页被复用。
        TryDelete(dbPath + "-wal");
        TryDelete(dbPath + "-shm");
        await ApplySchemaAsync(ct);
        return true;
    }

    public async Task SeedBuiltinAsync(CancellationToken ct)
    {
        // 幂等：种子文件不存在则跳过（素材对齐后由界面班填充 Resources/builtin_seed.json）。
        if (seedFilePath is null || !File.Exists(seedFilePath)) return;

        var json = await File.ReadAllTextAsync(seedFilePath, ct);
        await BuiltinSeed.ApplyAsync(db, json, ct);
    }

    private async Task<bool> QuickCheckAsync(CancellationToken ct)
    {
        try
        {
            return await db.WriteAsync(c =>
            {
                using var cmd = c.CreateCommand();
                cmd.CommandText = "PRAGMA quick_check";
                var result = cmd.ExecuteScalar() as string;
                return result == "ok";
            }, ct);
        }
        catch (SqliteException)
        {
            return false; // 连 quick_check 都抛异常视为损坏，走重建。
        }
    }

    private async Task ApplySchemaAsync(CancellationToken ct)
    {
        var schema = await ReadSchemaAsync(ct);
        await db.WriteAsync(c =>
        {
            using var cmd = c.CreateCommand();
            cmd.CommandText = schema;
            cmd.ExecuteNonQuery();
        }, ct);
    }

    private static async Task<string> ReadSchemaAsync(CancellationToken ct)
    {
        // 嵌入资源优先（随包内置），退回源码旁路文件（开发期）。
        var asm = typeof(DatabaseInitializer).Assembly;
        var resourceName = asm.GetManifestResourceNames()
            .FirstOrDefault(n => n.EndsWith("Schema.sql", StringComparison.Ordinal));
        if (resourceName is not null)
        {
            using var stream = asm.GetManifestResourceStream(resourceName)!;
            using var reader = new StreamReader(stream);
            return await reader.ReadToEndAsync(ct);
        }
        var path = Path.Combine(AppContext.BaseDirectory, "Schema.sql");
        if (File.Exists(path)) return await File.ReadAllTextAsync(path, ct);
        throw new TaoLiveException(ErrorCode.Internal, "建表脚本缺失：Schema.sql 未随包发布。");
    }

    private static void TryDelete(string path)
    {
        try { if (File.Exists(path)) File.Delete(path); } catch (IOException) { /* 备份重建路径尽力清理 */ }
    }
}
