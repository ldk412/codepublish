-- @testpoint: Regress, Function, Transaction_Eric
-- @owner: zhongshikang 
-- 执行 Redistribute 测试（不同参数设置），预期成功
-- 注意：标准 PostgreSQL 不支持 gp_interconnect_snd_queue_depth 和 gp_interconnect_queue_depth 参数
-- 这些参数仅在 Greenplum 数据库中有效
-- 在标准 PostgreSQL 中，这些设置将被忽略
SELECT SUM(length(long_tval)) AS sum_len_tval
FROM (SELECT jkey, repeat(tval, 10000) AS long_tval
      FROM small_table ORDER BY dkey LIMIT 20) foo
         JOIN (SELECT * FROM small_table ORDER BY dkey LIMIT 100) bar USING(jkey);