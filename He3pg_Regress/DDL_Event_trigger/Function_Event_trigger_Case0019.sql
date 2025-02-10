-- @testpoint: Regress, Function, Event_trigger
-- @owner: zhangtao 
-- 用例描述：测试为事件触发器添加注释
-- 为事件触发器添加注释，成功
COMMENT ON EVENT TRIGGER regress_event_trigger IS 'test comment';