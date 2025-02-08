-- @testpoint: Regress, Function, Collate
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
-- 聚合函数，成功
SELECT min(b), max(b) FROM collate_test1;
SELECT min(b), max(b) FROM collate_test2;

SELECT array_agg(b ORDER BY b) FROM collate_test1;
SELECT array_agg(b ORDER BY b) FROM collate_test2;

-- 预期失败：聚合函数中 ORDER BY 表达式不能影响聚合的排序规则
SELECT string_agg(x COLLATE "C", y COLLATE "POSIX") FROM collate_test10;
SELECT array_agg(x COLLATE "C" ORDER BY y COLLATE "POSIX") FROM collate_test10;
SELECT array_agg(a ORDER BY x COLLATE "C", y COLLATE "POSIX") FROM collate_test10;
-- 预期失败：聚合函数中 ORDER BY 表达式不能影响聚合的排序规则
SELECT array_agg(a ORDER BY x||y) FROM collate_test10;



-- 清理测试环境
DROP SCHEMA collate_tests CASCADE;