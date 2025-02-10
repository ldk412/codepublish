-- @testpoint: Regress, Function, Drop_if_exists
-- @owner: zhangtao 

-- 删除不存在的触发器，失败（
DROP TRIGGER test_trigger_exists ON test_exists;  --fail

-- 删除不存在的触发器，成功
DROP TRIGGER IF EXISTS test_trigger_exists ON test_exists;



-- 清理测试环境
DROP SCHEMA collate_tests CASCADE;
