-- @testpoint: Regress, Function, Drop_if_exists
-- @owner: zhangtao 
-- 用例描述：测试DROP SEQUENCE的IF EXISTS选项
-- 尝试删除不存在的序列，失败
DROP SEQUENCE test_sequence_exists;  --fail

-- 尝试删除不存在的序列，成功
DROP SEQUENCE IF EXISTS test_sequence_exists;

-- 创建序列，成功
CREATE SEQUENCE test_sequence_exists;

-- 删除序列，成功
DROP SEQUENCE IF EXISTS test_sequence_exists;

-- 再次删除序列，失败
DROP SEQUENCE test_sequence_exists;  --fail