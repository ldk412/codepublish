-- @testpoint: Regress, Function, Executor_Union
-- @owner: zhongshikang

-- 创建表，预期成功
drop table if exists VARCHAR_TBL;
CREATE TABLE VARCHAR_TBL(f1 varchar(1));
INSERT INTO VARCHAR_TBL (f1) VALUES ('a');
INSERT INTO VARCHAR_TBL (f1) VALUES ('A');
-- 检查带有未知常量的查询，预期成功
SELECT a.f1 FROM (SELECT 'test' AS f1 FROM varchar_tbl) a
UNION
SELECT b.f1 FROM (SELECT f1 FROM varchar_tbl) b
ORDER BY 1;
-- 预期失败：无法将字符串 'foo' 转换为 numeric 类型
SELECT '3.4'::numeric UNION SELECT 'foo';