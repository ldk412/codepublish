-- @testpoint: Regress, Function, DDL_create_function_3
-- @owner: xuhaixia 
-- 创建用户，成功
CREATE USER regress_unpriv_user;

-- 创建模式，成功
CREATE SCHEMA temp_func_test;

-- 授权模式，成功
GRANT ALL ON SCHEMA temp_func_test TO public;

-- 设置搜索路径，成功
SET search_path TO temp_func_test, public;