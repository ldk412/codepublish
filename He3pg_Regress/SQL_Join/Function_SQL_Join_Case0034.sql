-- @testpoint: Regress, Function, SQL_Join, Hash Join 的回归测试
-- @owner: sunhuiying 
--step1: 创建临时表 tenk1；expect: 成功
CREATE TEMP TABLE tenk1 (hundred INT, thousand INT, fivethous INT);

--step2: 插入数据；expect: 成功
INSERT INTO tenk1 VALUES (1, 1000, 5000), (2, 2000, 10000), (3, 3000, 15000);

--step3: 设置参数；expect: 成功
SET work_mem TO '64kB';
SET enable_mergejoin TO off;

--step4: 查询计划；expect: 显示查询计划
EXPLAIN (COSTS OFF)
SELECT count(*) FROM tenk1 a, tenk1 b
WHERE a.hundred = b.thousand AND (b.fivethous % 10) < 10;

--step5: 执行查询；expect: 返回计数结果
SELECT count(*) FROM tenk1 a, tenk1 b
WHERE a.hundred = b.thousand AND (b.fivethous % 10) < 10;

--step6: 重置参数；expect: 成功
RESET work_mem;
RESET enable_mergejoin;

--step7: 清理临时表；expect: 成功
DROP TABLE tenk1;