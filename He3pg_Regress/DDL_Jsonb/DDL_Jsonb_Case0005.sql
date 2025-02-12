-- @testpoint: Regress, Function, Jsonb
-- @owner: chenxumei

-- 测试用例5：验证JSONB的递归深度
-- 用例描述：验证JSONB的递归深度，设置最大堆栈深度并测试
-- Step1：设置最大堆栈深度
SET max_stack_depth = '100kB';
-- Step2：验证深度嵌套的数组
SELECT repeat('[', 10000)::jsonb; --应失败
-- Step3：验证深度嵌套的对象
SELECT repeat('{"a":', 10000)::jsonb; --应失败
-- Step4：重置最大堆栈深度
RESET max_stack_depth;

