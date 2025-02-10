-- @testpoint: Regress, Function, Event_trigger
-- @owner: zhangtao 
-- 用例描述：测试创建SQL事件触发器函数
-- 创建SQL事件触发器函数，失败（SQL函数不能作为事件触发器）
CREATE FUNCTION test_event_trigger_sql() RETURNS event_trigger AS $$
SELECT 1 $$ LANGUAGE sql;  --fail