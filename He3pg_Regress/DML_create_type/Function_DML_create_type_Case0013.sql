-- @testpoint: Regress, Function, DML_create_type
-- @owner: xuhaixia 
-- 删除表 mytab，成功
DROP TABLE mytab;

-- 删除类型 widget 和 city_budget，成功
DROP TYPE widget, city_budget;

-- 删除类型 myshell，成功
DROP TYPE myshell;

-- 删除类型 int42 和 text_w_default，成功
DROP TYPE int42, text_w_default;

-- 删除表 default_test，成功
DROP TABLE default_test;