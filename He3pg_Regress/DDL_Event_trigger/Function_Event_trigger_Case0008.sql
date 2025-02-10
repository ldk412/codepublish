-- @testpoint: Regress, Function, Event_trigger
-- @owner: zhangtao 
-- 用例描述：测试创建事件触发器（DDL命令结束）
-- 创建事件触发器，成功
CREATE EVENT TRIGGER regress_event_trigger_end ON ddl_command_end
   EXECUTE FUNCTION test_event_trigger();