-- @testpoint: Regress, Function, DDL_object_address
-- @owner:jiamin
-- 前置：检查资源是否存在，如存在则清理资源，预期成功
DROP FOREIGN DATA WRAPPER if exists addr_fdw CASCADE;
DROP PUBLICATION if exists addr_pub;
DROP SUBSCRIPTION if exists addr_sub;
DROP SCHEMA if exists addr_nsp CASCADE;
DO $$
    BEGIN
        -- 检查角色是否存在
        IF EXISTS (SELECT 1 FROM pg_roles WHERE rolname = 'addr_user') THEN
            -- 如果角色存在，则删除其拥有的对象
            EXECUTE 'DROP OWNED BY addr_user;';
        END IF;
    END $$;
DROP USER  if exists addr_user;
-- 创建用户，成功
CREATE USER addr_user;
-- 创建模式，成功
CREATE SCHEMA addr_nsp;


-- 测试用例：设置搜索路径，成功
SET search_path TO 'addr_nsp';

--清理资源，成功
DROP USER addr_user;
DROP SCHEMA addr_nsp CASCADE;