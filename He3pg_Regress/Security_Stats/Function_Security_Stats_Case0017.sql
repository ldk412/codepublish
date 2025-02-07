-- @testpoint: Regress, Function, Security_Stats
-- @owner: wuxiaofeng 
-- 用例描述17：检查统计信息快照时间戳
-- 预期结果：成功
SELECT pr.snap_ts < pg_stat_get_snapshot_timestamp() AS snapshot_newer
FROM prevstats AS pr;