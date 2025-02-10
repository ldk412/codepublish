-- @testpoint: Regress, Function, Event_trigger
-- @owner: zhangtao 
-- 用例描述：测试创建带有无效事件的事件触发器
-- 创建事件触发器，失败（不能在事件触发器上设置事件触发器）
 CREATE EVENT TRIGGER regress_event_trigger2 ON ddl_command_start
    WHEN TAG IN ('DROP EVENT TRIGGER')
    EXECUTE PROCEDURE test_event_trigger();  --fail