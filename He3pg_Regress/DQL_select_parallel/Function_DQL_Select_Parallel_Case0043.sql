-- @testpoint: Regress, Function, Select_Parallel
-- @owner: ruanxiaodong


-- 测试子查询与部分路径（partial_paths）之间的交互
-- 预期成功

-- 在本地设置最小并行表扫描大小为0
SET LOCAL min_parallel_table_scan_size TO 0; 
-- 创建一个带有安全屏障的视图
CREATE VIEW tenk1_vw_sec WITH (security_barrier) AS SELECT * FROM tenk1; 
-- 解释查询计划
EXPLAIN (COSTS OFF)
SELECT 1 FROM tenk1_vw_sec WHERE EXISTS (SELECT 1 WHERE unique1 = 0); 
rollback; -- 回滚事务，撤销所有更改