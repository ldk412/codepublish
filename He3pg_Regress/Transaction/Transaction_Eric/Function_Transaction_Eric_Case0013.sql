-- @testpoint: Regress, Function, Transaction_Eric
-- @owner: zhongshikang 
-- 测试参数范围，预期失败
-- 注意：标准 PostgreSQL 不支持 gp_interconnect_snd_queue_depth 和 gp_interconnect_queue_depth 参数
-- 这些参数仅在 Greenplum 数据库中有效,在标准 PostgreSQL 中，这些设置将被忽略
SET gp_interconnect_snd_queue_depth TO -1; -- ERROR
SET gp_interconnect_snd_queue_depth TO 0; -- ERROR
SET gp_interconnect_snd_queue_depth TO 4097; -- ERROR
-- ERROR: unrecognized configuration parameter "gp_interconnect_snd_queue_depth"
SET gp_interconnect_queue_depth TO -1; -- ERROR
SET gp_interconnect_queue_depth TO 0; -- ERROR
SET gp_interconnect_queue_depth TO 4097; -- ERROR
-- ERROR: unrecognized configuration parameter "gp_interconnect_queue_depth"