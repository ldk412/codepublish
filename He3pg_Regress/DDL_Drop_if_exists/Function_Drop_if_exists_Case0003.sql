-- @testpoint: Regress, Function, Drop_if_exists
-- @owner: zhangtao 
-- 用例描述：测试DROP INDEX的IF EXISTS选项
-- 设置搜索路径
SET search_path = collate_tests;
create table test_exists (a text);


-- 尝试删除不存在的索引，失败
DROP INDEX test_index_exists;  --fail

-- 尝试删除不存在的索引，成功
DROP INDEX IF EXISTS test_index_exists;

-- 创建索引，成功
CREATE INDEX test_index_exists ON test_exists(a);

-- 删除索引，成功
DROP INDEX IF EXISTS test_index_exists;

-- 再次删除索引，失败
DROP INDEX test_index_exists;  --fail


-- 清理环境
drop table test_exists;