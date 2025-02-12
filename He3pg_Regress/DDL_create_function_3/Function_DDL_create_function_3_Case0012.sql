-- @testpoint: Regress, Function, DDL_create_function_3
-- @owner: xuhaixia 
-- 删除模式 temp_func_test 及其所有对象，成功
\set VERBOSITY terse \\ -- suppress cascade details
DROP SCHEMA temp_func_test CASCADE;
\set VERBOSITY default

-- 删除用户 regress_unpriv_user，成功
DROP USER regress_unpriv_user;

-- 重置搜索路径，成功
RESET search_path;