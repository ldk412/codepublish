-- @testpoint: Regress, Function, DDL_Alter_Table2
-- @owner: lidiankun

-- 测试用例45: 测试外键和注释的兼容性
-- Step1: 创建表和外键

CREATE TABLE comment_test_child (
  id int CONSTRAINT comment_test_child_fk REFERENCES comment_test);
CREATE INDEX comment_test_child_fk ON comment_test_child(id);
-- 预期结果：成功

-- Step2: 添加注释
COMMENT ON COLUMN comment_test_child.id IS 'Column ''id'' on comment_test_child';
COMMENT ON INDEX comment_test_child_fk IS 'Index backing the FOREIGN KEY of comment_test_child';
COMMENT ON CONSTRAINT comment_test_child_fk ON comment_test_child IS 'FOREIGN KEY constraint of comment_test_child';
-- 预期结果：成功

-- Step3: 修改父表列类型
ALTER TABLE comment_test ALTER COLUMN id SET DATA TYPE int USING id::integer;
-- 预期结果：成功

-- Step4: 查询注释
SELECT col_description('comment_test_child'::regclass, 1) as comment;
SELECT indexrelid::regclass::text as index, obj_description(indexrelid, 'pg_class') as comment FROM pg_index where indrelid = 'comment_test_child'::regclass ORDER BY 1, 2;
SELECT conname as constraint, obj_description(oid, 'pg_constraint') as comment FROM pg_constraint where conrelid = 'comment_test_child'::regclass ORDER BY 1, 2;
-- 预期结果：注释保留完整

-- Step5: 清理测试环境
DROP TABLE comment_test_child;
DROP TABLE comment_test;
-- 预期结果：成功



