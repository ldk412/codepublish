-- @testpoint: Regress, Function, DML_create_view
-- @owner: xuhaixia 
-- 查询 pg_class 表，检查视图存储位置，成功
SELECT relname FROM pg_class
    WHERE relname LIKE 'v_'
    AND relnamespace = (SELECT oid FROM pg_namespace WHERE nspname = 'temp_view_test')
    ORDER BY relname;
-- 输出：
--  relname 
-- ---------
--  v1
--  v2
--  v3
--  v4
--  v5
--  v6
--  v7
--  v8
--  v9
-- (9 rows)

SELECT relname FROM pg_class
    WHERE relname LIKE 'v%'
    AND relnamespace IN (SELECT oid FROM pg_namespace WHERE nspname LIKE 'pg_temp%')
    ORDER BY relname;
-- 输出：
--  relname  
-- -----------
--  v10_temp
--  v11_temp
--  v12_temp
--  v13_temp
--  v1_temp
--  v2_temp
--  v4_temp
--  v5_temp
--  v6_temp
--  v7_temp
--  v8_temp
--  v9_temp
-- (12 rows)