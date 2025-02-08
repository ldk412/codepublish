-- @testpoint: Regress, Function, DQL_async
-- @owner: jikang 
-- 预期结果：执行成功，返回结果为 0
SELECT pg_notification_queue_usage();