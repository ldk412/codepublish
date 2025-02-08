-- @testpoint: Regress, Function, DML_copy2
-- @owner: xuhaixia 
-- 创建临时表，成功
CREATE TEMP TABLE testnl (a int, b text, c int);

-- 测试连续换行符，成功
COPY testnl FROM stdin CSV;

-- 测试结束标记，成功
CREATE TEMP TABLE testeoc (a text);
COPY testeoc FROM stdin CSV;
COPY testeoc TO stdout CSV;