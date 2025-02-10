-- @testpoint: Regress, Function, Drop_if_exists
-- @owner: zhangtao 
-- 用例描述：测试DROP VIEW的IF EXISTS选项
-- 设置搜索路径
SET search_path = collate_tests;
-- 尝试删除不存在的视图，失败
DROP VIEW test_view_exists;  --fail

-- 尝试删除不存在的视图，成功
DROP VIEW IF EXISTS test_view_exists;

-- 创建视图，成功
CREATE VIEW test_view_exists AS SELECT * FROM test_exists;

-- 删除视图，成功
DROP VIEW IF EXISTS test_view_exists;

-- 再次删除视图，失败
DROP VIEW test_view_exists;  --fail