-- @testpoint: Regress, Function, Collate
-- @owner: zhangwenlin
-- 创建SCHEMA collate_tests;
DROP SCHEMA IF EXISTS collate_tests CASCADE;
CREATE SCHEMA collate_tests;
-- 设置搜索路径
SET search_path = collate_tests;
-- 创建排序规则（成功）
CREATE COLLATION mycoll1 FROM "C";

-- 创建排序规则（成功）
CREATE COLLATION mycoll2 ( LC_COLLATE = "POSIX", LC_CTYPE = "POSIX" );

-- 创建排序规则（从默认排序规则创建）失败
CREATE COLLATION mycoll3 FROM "default"; --fail ：collation "default" cannot be copied

-- 删除排序规则（成功）
DROP COLLATION mycoll1;

-- 创建表并应用排序规则（成功）
CREATE TABLE collate_test23 (f1 text collate mycoll2);

-- 删除排序规则（排序规则正在被表使用）失败
DROP COLLATION mycoll2; --fail：cannot drop collation mycoll2 because other objects depend on it

-- 创建排序规则（非小写标识符）失败
 CREATE COLLATION case_coll ("Lc_Collate" = "POSIX", "Lc_Ctype" = "POSIX");--fail

-- 清理测试环境
\set VERBOSITY terse
DROP SCHEMA collate_tests CASCADE;