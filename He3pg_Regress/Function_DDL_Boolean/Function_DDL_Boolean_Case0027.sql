-- @testpoint: Regress, Function, DDL_Boolean
-- @owner: lidiankun

--测试用例27: 测试布尔值在规则中的使用。预期结果：成功
--Step 1: 创建一个表并插入布尔值
CREATE TABLE test_rule_table (b bool);
INSERT INTO test_rule_table (b) VALUES (true);

--Step 2: 创建一个规则，使用布尔值逻辑
CREATE RULE test_rule AS ON INSERT TO test_rule_table WHERE (NEW.b) DO NOTHING;

--Step 3: 测试规则的行为
INSERT INTO test_rule_table (b) VALUES (false);



