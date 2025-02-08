-- @testpoint: Regress, Function, DQL_async
-- @owner: jikang 
-- 预期结果：执行失败，返回错误信息：channel name too long
SELECT pg_notify('notify_async_channel_name_too_long______________________________', 'sample_message1');