-- @testpoint: Regress, Function, DML_create_view
-- @owner: xuhaixia 
-- 查询 pg_class 表，检查视图存储位置，成功
SELECT relname FROM pg_class
    WHERE relname LIKE 'nontemp%'
    AND relnamespace = (SELECT oid FROM pg_namespace WHERE nspname = 'testviewschm2')
    ORDER BY relname;
-- 输出：
--  relname  
-- -----------
--  nontemp1
--  nontemp2
--  nontemp3
--  nontemp4
-- (4 rows)

SELECT relname FROM pg_class
    WHERE relname LIKE 'temporal%'
    AND relnamespace IN (SELECT oid FROM pg_namespace WHERE nspname LIKE 'pg_temp%')
    ORDER BY relname;
-- 输出：
--  relname  
-- -----------
--  temporal1
--  temporal2
--  temporal3
--  temporal4
-- (4 rows)