-- @testpoint: Regress, Function, Macaddr8
-- @owner: chenxumei

-- 测试用例7：创建基于macaddr8字段的B树索引和哈希索引
-- 用例描述：为macaddr8_data表的macaddr8字段创建B树索引和哈希索引
-- Step1：为macaddr8_data表的macaddr8字段创建B树索引
CREATE INDEX macaddr8_data_btree ON macaddr8_data USING btree (b);
-- Step2：为macaddr8_data表的macaddr8字段创建哈希索引
CREATE INDEX macaddr8_data_hash ON macaddr8_data USING hash (b);
-- 预期结果：成功创建两个索引

