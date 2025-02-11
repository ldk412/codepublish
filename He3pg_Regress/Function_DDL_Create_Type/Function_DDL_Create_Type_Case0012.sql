-- @testpoint: Regress, Function, DDL_Create_Type
-- @owner: lidiankun

--测试用例12: 测试用户定义类型的typmod使用。预期结果：成功
--Step1: 创建带有typmod的临时表mytab
CREATE TEMP TABLE mytab (foo widget(42,13));

--Step2: 查询表结构以验证typmod
SELECT format_type(atttypid,atttypmod) FROM pg_attribute
WHERE attrelid = 'mytab'::regclass AND attnum > 0;





