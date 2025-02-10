-- @testpoint: Regress, Function, Event_trigger
-- @owner: zhangtao 
-- 用例描述：测试创建有效的事件触发器
-- 创建事件触发器，成功
CREATE EVENT TRIGGER regress_event_trigger ON ddl_command_start
   EXECUTE PROCEDURE test_event_trigger();