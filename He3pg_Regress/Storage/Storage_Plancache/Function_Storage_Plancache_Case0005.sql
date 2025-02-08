-- @testpoint: Regress, Function, Storage_Plancache
-- @owner: zhongshikang 
-- 修改表结构
ALTER TABLE pcachetest ADD COLUMN q3 bigint;
-- 执行之前的准备语句，验证计划失效
EXECUTE prepstmt; -- 预期失败：结果类型改变
-- 错误：
--  ERROR:  cached plan must not change result type
EXECUTE prepstmt2(123); -- 预期失败：结果类型改变
-- 错误：
--  ERROR:  cached plan must not change result type
-- 恢复表结构
ALTER TABLE pcachetest DROP COLUMN q3;
-- 执行之前的准备语句，验证计划重新生效
EXECUTE prepstmt;
-- 预期：成功执行，返回表中的数据
-- 结果：
--         q1        |        q2
-- ------------------+-------------------
--  4567890123456789 | -4567890123456789
--  4567890123456789 |               123
--               123 |               456
--               123 |  4567890123456789
--  4567890123456789 |  4567890123456789
-- (5 rows)
EXECUTE prepstmt2(123);
-- 预期：成功执行，返回匹配 `q1 = 123` 的数据
-- 结果：
--  q1  |        q2
-- -----+------------------
--  123 |              456
--  123 | 4567890123456789
-- (2 rows)