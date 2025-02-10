-- @testpoint: Regress, Function, Truncate
-- @owner: zhangtao 
sql复制
-- 用例描述：测试TRUNCATE的RESTRICT和CASCADE选项
-- 设置搜索路径
SET search_path = collate_tests;
-- 创建表并插入数据，成功
CREATE TABLE truncate_a (col1 integer primary key);


-- 测试RESTRICT选项失败，因为存在外键约束，失败
TRUNCATE TABLE truncate_a RESTRICT;

-- 测试CASCADE选项成功，因为级联删除外键约束，成功
TRUNCATE TABLE truncate_a CASCADE;

-- 清理环境
drop table truncate_a;