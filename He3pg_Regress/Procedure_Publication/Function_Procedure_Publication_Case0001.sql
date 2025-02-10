-- @testpoint: Regress, Function, Procedure_Publication
-- @owner: huangwei
-- 创建角色和设置会话授权
-- 预期结果：成功
CREATE ROLE regress_publication_user LOGIN SUPERUSER;
CREATE ROLE regress_publication_user2;
CREATE ROLE regress_publication_user_dummy LOGIN NOSUPERUSER;
SET SESSION AUTHORIZATION 'regress_publication_user';