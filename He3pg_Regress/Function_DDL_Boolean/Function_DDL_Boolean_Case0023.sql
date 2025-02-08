-- @testpoint: Regress, Function, DDL_Boolean
-- @owner: lidiankun

--测试用例23: 测试布尔值在XML数据中的使用。预期结果：成功
--Step 1: 创建一个表并插入布尔值
CREATE TABLE test_xml_table (b bool, xml_data xml);


--Step 2: 测试布尔值在XML数据中的行为
SELECT b, xpath('//value/text()', xml_data) FROM test_xml_table WHERE b = true;



