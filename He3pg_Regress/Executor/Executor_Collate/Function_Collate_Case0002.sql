-- @testpoint: Regress, Function, Collate
-- @owner: zhangwenlin

-- 准备测试数据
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

-- 创建域并测试，成功
CREATE DOMAIN testdomain_p AS text COLLATE "POSIX";
-- 预期失败：整数类型不能指定排序规则
CREATE DOMAIN testdomain_i AS int COLLATE "POSIX";

CREATE TABLE collate_test4 (
    a int,
    b testdomain_p
);
INSERT INTO collate_test4 SELECT * FROM collate_test1;
SELECT a, b FROM collate_test4 ORDER BY b;

-- 清理测试环境
DROP SCHEMA collate_tests CASCADE;