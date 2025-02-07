-- @testpoint: Regress, Function, Security_Stats
-- @owner: wuxiaofeng 
-- 用例描述12：执行索引扫描
-- 预期结果：成功
SET enable_bitmapscan TO off;
SELECT count(*) FROM tenk2 WHERE unique1 = 1;
RESET enable_bitmapscan;