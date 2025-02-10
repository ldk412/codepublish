-- @testpoint: Regress, Function, Transaction_Hs_Standby_Disallowed
-- @owner: zhongshikang
-- 执行 INSERT 操作
BEGIN;
insert into hs1 values (37);
-- 预期成功
ROLLBACK;
-- 执行 DELETE 操作
BEGIN;
delete from hs1 where id = 1;
-- 预期成功
ROLLBACK;
-- 执行 UPDATE 操作
BEGIN;
update hs1 set data = NULL where id > 0;
-- 预期成功
ROLLBACK;
-- 执行 TRUNCATE 操作
BEGIN;
truncate hs3;
-- 预期成功
ROLLBACK;