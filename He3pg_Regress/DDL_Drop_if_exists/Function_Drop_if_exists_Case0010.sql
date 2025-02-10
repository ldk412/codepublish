-- @testpoint: Regress, Function, Drop_if_exists
-- @owner: zhangtao 

-- 删除不存在的扩展，成功
DROP EXTENSION IF EXISTS test_extension_exists;

