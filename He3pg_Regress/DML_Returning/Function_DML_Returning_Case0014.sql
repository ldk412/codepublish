-- @testpoint: Regress, Function, DML_Returning, INSERT RETURNING 使用 DEFAULT VALUES 和表别名
-- @owner: sunhuiying 
-- step1: 创建临时表; expect: 成功
CREATE TEMP TABLE foo (f1 serial, f2 text, f3 int default 42);

-- step2: 插入默认值并使用表别名; expect: 插入成功并返回列
INSERT INTO foo AS bar DEFAULT VALUES RETURNING bar.f3;

-- 预期结果：
-- f3 
-- ----
-- 42

-- step3: 插入默认值并使用表别名返回列; expect: 成功
INSERT INTO foo AS bar DEFAULT VALUES RETURNING bar.*;

-- 预期结果：
-- f1 | f2 | f3 
-- ----+----+----
-- 2 |    | 42

-- step4: 清理资源; expect: 成功删除表
DROP TABLE foo;