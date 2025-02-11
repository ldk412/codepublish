-- @testpoint: Regress, Function, Procedure_Fast_Default
-- @owner: huangwei
-- 清理环境，预期成功
--DROP TABLE vtype;
--DROP TABLE vtype2;
--DROP TABLE follower;
--DROP TABLE leader;
--DROP FUNCTION test_trigger();
--DROP TABLE t1;
DROP FUNCTION set(name);
DROP FUNCTION comp();
DROP TABLE m;
DROP TABLE has_volatile;
DROP EVENT TRIGGER has_volatile_rewrite;
DROP FUNCTION log_rewrite;
DROP SCHEMA fast_default;