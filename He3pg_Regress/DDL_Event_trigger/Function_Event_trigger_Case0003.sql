-- @testpoint: Regress, Function, Event_trigger
-- @owner: zhangtao 
-- 用例描述：测试事件触发器函数作为普通函数调用
-- 调用事件触发器函数，失败（不能作为普通函数调用）
SELECT test_event_trigger(); --fail