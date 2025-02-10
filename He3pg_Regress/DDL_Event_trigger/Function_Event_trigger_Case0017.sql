-- @testpoint: Regress, Function, Event_trigger
-- @owner: zhangtao 
-- 用例描述：测试创建带有参数的事件触发器
-- 创建事件触发器，失败（不能有参数）
 CREATE EVENT TRIGGER regress_event_trigger2 ON ddl_command_start
    EXECUTE PROCEDURE test_event_trigger('argument not allowed'); --fail