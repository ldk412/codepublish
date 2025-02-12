-- @testpoint: Regress, Function, Event_trigger
-- @owner: zhangtao 
-- 用例描述：测试创建带有重复过滤变量的事件触发器
-- 创建事件触发器，失败（不能有相同的过滤变量两次）
 CREATE EVENT TRIGGER regress_event_trigger2 ON ddl_command_start WHEN TAG IN ('create table') AND TAG IN ('CREATE FUNCTION') EXECUTE PROCEDURE test_event_trigger();  --fail