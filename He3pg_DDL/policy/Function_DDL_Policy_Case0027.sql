--  @owner:ruanxiaodong
--  @testpoint:临时表定义行访问控制策略，合理报错
-- 删除本地临时表 test_policy8（如果存在）
DROP TABLE IF EXISTS test_policy8 CASCADE;

-- 创建本地临时表 test_policy8
CREATE TEMPORARY TABLE test_policy8 (id INT, usr VARCHAR(20));

-- 创建行访问控制策略
DROP POLICY IF EXISTS pol8 ON test_policy8;
CREATE POLICY pol8 ON test_policy8 FOR UPDATE TO PUBLIC USING (usr = CURRENT_USER);

-- 删除全局临时表 test_policy9（如果存在）
DROP TABLE IF EXISTS test_policy9 CASCADE;

-- 创建全局临时表 test_policy9
CREATE GLOBAL TEMPORARY TABLE test_policy9 (id INT, usr VARCHAR(20));

-- 创建行访问控制策略，成功：只有本地临时表不支持创建行访问控制策略
DROP POLICY IF EXISTS pol9 ON test_policy9;
CREATE POLICY pol9 ON test_policy9 FOR UPDATE TO PUBLIC USING (usr = CURRENT_USER);

-- 删除表
DROP TABLE IF EXISTS test_policy8 CASCADE;
DROP TABLE IF EXISTS test_policy9 CASCADE;