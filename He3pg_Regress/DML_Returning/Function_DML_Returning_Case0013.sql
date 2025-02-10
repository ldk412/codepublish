-- @testpoint: Regress, Function, DML_Returning, DROP TABLE 时使用 CASCADE
-- @owner: sunhuiying 
-- step1: 创建继承表; expect: 成功
CREATE TEMP TABLE foo (f1 serial, f2 text, f3 int);
CREATE TEMP TABLE foochild (fc int) INHERITS (foo);

-- step2: 插入数据到继承表; expect: 插入成功
INSERT INTO foochild VALUES (123, 'child', 999, -123);

-- step3: 清理资源; expect: 成功删除表及其继承表
DROP TABLE foochild CASCADE;
DROP TABLE foo CASCADE;