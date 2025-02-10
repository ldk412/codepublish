-- @testpoint: Regress, Function, Event_trigger
-- @owner: zhangtao 
-- 用例描述：测试创建事件触发器时使用无效的事件类型
-- 创建事件触发器，失败（elephant_bootstrap 不是有效的事件类型）
CREATE EVENT TRIGGER regress_event_trigger ON elephant_bootstrap EXECUTE PROCEDURE test_event_trigger();  --fail