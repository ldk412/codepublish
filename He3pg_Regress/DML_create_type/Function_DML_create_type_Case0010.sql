-- @testpoint: Regress, Function, DML_create_type
-- @owner: xuhaixia 
-- 创建临时表 mytab，失败（无效的 NUMERIC 类型修饰符）
-- 预期失败：无效的 NUMERIC 类型修饰符
CREATE TEMP TABLE mytab (foo widget(42,13,7));
ERROR:  invalid NUMERIC type modifier
LINE 1: CREATE TEMP TABLE mytab (foo widget(42,13,7));
                                     ^

-- 创建临时表 mytab，成功
CREATE TEMP TABLE mytab (foo widget(42,13));

-- 查询表 mytab 的类型修饰符，成功
SELECT format_type(atttypid,atttypmod) FROM pg_attribute
WHERE attrelid = 'mytab'::regclass AND attnum > 0;
-- 输出：
--   format_type  
-- ---------------
--  widget(42,13)
-- (1 row)