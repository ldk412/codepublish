-- @testpoint: Regress, Function, DQL_async
-- @owner: jikang 
-- 预期结果：执行成功
NOTIFY notify_async2;
LISTEN notify_async2;
UNLISTEN notify_async2;
UNLISTEN *;