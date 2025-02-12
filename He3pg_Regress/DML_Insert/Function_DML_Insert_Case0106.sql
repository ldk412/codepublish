-- @testpoint: Regress, Function, DML_Insert
-- @owner: zhangrongzhen 
-- 测试用例106：测试多列范围分区表的 minvalue/maxvalue 限制，失败
CREATE TABLE mcrparted (a int, b int, c int) PARTITION BY RANGE (a, abs(b), c);
CREATE TABLE mcrparted0 PARTITION OF mcrparted FOR VALUES FROM (MINVALUE, 0, 0) TO (1, MAXVALUE, MAXVALUE);
-- 预期错误：ERROR:  every bound following MINVALUE must also be MINVALUE
-- LINE 1: ...partition of mcrparted for values from (minvalue, 0, 0) to (...

CREATE TABLE mcrparted2 PARTITION OF mcrparted FOR VALUES FROM (10, 6, MINVALUE) TO (10, MAXVALUE, MINVALUE);
-- 预期错误：ERROR:  every bound following MAXVALUE must also be MAXVALUE
-- LINE 1: ...r values from (10, 6, minvalue) to (10, maxvalue, minvalue);

CREATE TABLE mcrparted4 PARTITION OF mcrparted FOR VALUES FROM (21, MINVALUE, 0) TO (30, 20, MINVALUE);
-- 预期错误：ERROR:  every bound following MINVALUE must also be MINVALUE
-- LINE 1: ...ition of mcrparted for values from (21, minvalue, 0) to (30,...

