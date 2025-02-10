-- @testpoint: Regress, Function, Event_trigger
-- @owner: zhangtao 
-- 用例描述：测试创建带有无效过滤条件的事件触发器
-- 创建事件触发器，失败（food 不是有效的过滤变量）
CREATE EVENT TRIGGER regress_event_trigger2 ON ddl_command_start WHEN food IN ('sandwich') EXECUTE PROCEDURE test_event_trigger();  --fail