-- @testpoint: Regress, Function, DML_Returning, INSERT RETURNING 使用表别名
-- @owner: sunhuiying 
-- step1: 创建临时表; expect: 成功
CREATE TEMP TABLE foo (f1 int, f2 text, f3 int default 42);

-- step2: 使用别名插入并返回列; expect: 插入成功并返回指定列
INSERT INTO foo AS bar DEFAULT VALUES RETURNING bar.f3;

-- 预期结果：
-- f3 
-- ----
-- 42

-- step3: 清理资源; expect: 成功删除表
DROP TABLE foo;