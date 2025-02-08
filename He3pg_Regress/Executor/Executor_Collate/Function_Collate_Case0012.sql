-- @testpoint: Regress, Function, Collate：UNION 和其他集合操作
-- @owner: zhangwenlin
-- 创建测试数据
-- 创建SCHEMA collate_tests;
DROP SCHEMA IF EXISTS collate_tests CASCADE;
CREATE SCHEMA collate_tests;
-- 设置搜索路径
SET search_path = collate_tests;
-- 创建表collate_test1
CREATE TABLE collate_test1 (
                               a int,
                               b text COLLATE "C" NOT NULL
);
-- 查看表结构，成功
\d collate_test1
-- 创建表 collate_test2
CREATE TABLE collate_test2 (
                               a int,
                               b text COLLATE "POSIX"
);
-- 插入数据并查询，成功
INSERT INTO collate_test1 VALUES (1, 'abc'), (2, 'Abc'), (3, 'bbc'), (4, 'ABD');
INSERT INTO collate_test2 SELECT * FROM collate_test1;
-- UNION 和其他集合操作，成功
SELECT a, b FROM collate_test1 UNION ALL SELECT a, b FROM collate_test1 ORDER BY 2;
SELECT a, b FROM collate_test2 UNION SELECT a, b FROM collate_test2 ORDER BY 2;
SELECT a, b FROM collate_test2 WHERE a < 4 INTERSECT SELECT a, b FROM collate_test2 WHERE a > 1 ORDER BY 2;
SELECT a, b FROM collate_test2 EXCEPT SELECT a, b FROM collate_test2 WHERE a < 2 ORDER BY 2;

-- 预期失败：集合操作中使用了不兼容的排序规则
SELECT a, b FROM collate_test1 UNION ALL SELECT a, b FROM collate_test2 ORDER BY 2; -- fail
SELECT a, b FROM collate_test1 UNION ALL SELECT a, b FROM collate_test2; -- ok
SELECT a, b FROM collate_test1 UNION SELECT a, b FROM collate_test2 ORDER BY 2; -- fail
SELECT a, b COLLATE "C" FROM collate_test1 UNION SELECT a, b FROM collate_test2 ORDER BY 2; -- ok
SELECT a, b FROM collate_test1 INTERSECT SELECT a, b FROM collate_test2 ORDER BY 2; -- fail
SELECT a, b FROM collate_test1 EXCEPT SELECT a, b FROM collate_test2 ORDER BY 2; -- fail

-- 预期失败：创建表时使用了不兼容的排序规则
CREATE TABLE test_u AS SELECT a, b FROM collate_test1 UNION ALL SELECT a, b FROM collate_test2; -- fail


-- 清理测试环境
DROP SCHEMA collate_tests CASCADE;