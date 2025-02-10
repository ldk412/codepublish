-- @testpoint: Regress, Function, DML_Returning, 事务中的 CREATE SCHEMA 和 ROLLBACK
-- @owner: sunhuiying 
-- step1: 开始事务; expect: 成功
BEGIN;

-- step2: 创建用户; expect: 成功
CREATE USER u_abort_01 WITH PASSWORD 'Password1@';

-- step3: 创建模式并指定所有者; expect: 创建成功
CREATE SCHEMA authorization u_abort_01
CREATE TABLE films (title text, release date, awards text[])
CREATE VIEW winners AS SELECT title, release FROM films WHERE awards IS NOT NULL;

-- step4: 回滚事务; expect: 成功
ROLLBACK;

-- step5: 清理剩余资源; expect: 成功
DROP USER IF EXISTS u_abort_01;