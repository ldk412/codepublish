-- @testpoint: Regress, Function, Macaddr
-- @owner: chenxumei

-- 测试用例3：为macaddr_data表创建B树索引和哈希索引
-- 用例描述：为macaddr_data表的macaddr字段创建B树索引和哈希索引
-- Step1：为macaddr_data表的macaddr字段创建B树索引
CREATE INDEX macaddr_data_btree ON macaddr_data USING btree (b);
-- Step2：为macaddr_data表的macaddr字段创建哈希索引
CREATE INDEX macaddr_data_hash ON macaddr_data USING hash (b);
-- 预期结果：成功创建两个索引

