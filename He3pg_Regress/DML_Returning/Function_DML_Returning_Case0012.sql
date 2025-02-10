-- @testpoint: Regress, Function, DML_Returning, SELECT FROM pg_namespace 和事务管理中的用户授权
-- @owner: sunhuiying 
-- step1: 创建用户; expect: 成功
CREATE USER u_abort_01 WITH PASSWORD 'Password1@';

-- step2: 开始事务; expect: 成功
BEGIN;

-- step3: 创建模式和表; expect: 创建成功
CREATE SCHEMA authorization u_abort_01
CREATE TABLE films (title text, release date, awards text[])
CREATE VIEW winners AS SELECT title, release FROM films WHERE awards IS NOT NULL;

-- step4: 回滚事务; expect: 成功
ROLLBACK;

-- step5: 清理资源; expect: 成功删除用户
DROP USER u_abort_01;