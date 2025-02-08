-- @testpoint: Regress, Function, DML_Arrays
-- @owner: wuxiaofeng 
-- 测试 `array_agg` 函数
SELECT array_agg(unique1) FROM (SELECT unique1 FROM tenk1 WHERE unique1 < 15 ORDER BY unique1) ss;
SELECT array_agg(ten) FROM (SELECT ten FROM tenk1 WHERE unique1 < 15 ORDER BY unique1) ss;
SELECT array_agg(nullif(ten, 4)) FROM (SELECT ten FROM tenk1 WHERE unique1 < 15 ORDER BY unique1) ss;
SELECT array_agg(unique1) FROM tenk1 WHERE unique1 < -15;

-- 清理环境