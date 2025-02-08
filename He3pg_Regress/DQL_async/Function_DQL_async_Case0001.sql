-- @testpoint: Regress, Function, DQL_async
-- @owner: jikang 
-- 预期结果：执行成功
SELECT pg_notify('notify_async1', 'sample message1');