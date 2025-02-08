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
-- 创建表 collate_test2，成功
CREATE TABLE collate_test2 (
                               a int,
                               b text COLLATE "POSIX"
);

-- 创建域
CREATE DOMAIN testdomain_p AS text COLLATE "POSIX";
-- 创建表 collate_test5 并测试，成功
CREATE TABLE collate_test5 (
    a int,
    b testdomain_p COLLATE "C"
);
INSERT INTO collate_test5 SELECT * FROM collate_test1;
SELECT a, b FROM collate_test5 ORDER BY b;


-- 清理测试环境
DROP SCHEMA collate_tests CASCADE;