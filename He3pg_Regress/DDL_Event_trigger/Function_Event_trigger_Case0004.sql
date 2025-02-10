-- @testpoint: Regress, Function, Event_trigger
-- @owner: zhangtao 
-- 用例描述：测试创建带有参数的事件触发器函数
-- 创建带有参数的事件触发器函数，失败（事件触发器函数不能有参数）
CREATE FUNCTION test_event_trigger_arg(name text)
RETURNS event_trigger AS $$ BEGIN RETURN 1; END $$ LANGUAGE plpgsql;  --fail