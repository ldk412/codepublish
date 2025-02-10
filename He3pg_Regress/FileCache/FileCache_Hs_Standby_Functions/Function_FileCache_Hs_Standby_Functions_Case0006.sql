-- @testpoint: Regress, Function, FileCache_Hs_Standby_Functions
-- @owner: zhongshikang 
-- 查询 pg_prepared_xacts 表，预期返回无行
select * from pg_prepared_xacts;
-- 预期结果：
--  transaction | gid | prepared | owner | database
--  -------------+-----+----------+-------+----------
--  (0 rows)