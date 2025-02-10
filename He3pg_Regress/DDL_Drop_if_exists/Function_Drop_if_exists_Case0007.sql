-- @testpoint: Regress, Function, Drop_if_exists
-- @owner: zhangtao 
-- 用例描述：测试DROP DOMAIN的IF EXISTS选项
-- 尝试删除不存在的域，失败
DROP DOMAIN test_domain_exists; --fail

-- 尝试删除不存在的域，成功（
DROP DOMAIN IF EXISTS test_domain_exists;

-- 创建域，成功
CREATE DOMAIN test_domain_exists AS int NOT NULL CHECK (VALUE > 0);

-- 删除域，成功
DROP DOMAIN IF EXISTS test_domain_exists;

-- 再次删除域，失败
DROP DOMAIN test_domain_exists;  --fail