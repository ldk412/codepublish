-- @testpoint: Regress, Function, Event_trigger
-- @owner: zhangtao 
-- 用例描述：测试创建事件触发器函数
-- 创建事件触发器函数，成功
CREATE FUNCTION test_event_trigger() RETURNS event_trigger AS $$
BEGIN
    RAISE NOTICE 'test_event_trigger: % %', tg_event, tg_tag;
END
$$ LANGUAGE plpgsql;



--drop function  test_event_trigger();