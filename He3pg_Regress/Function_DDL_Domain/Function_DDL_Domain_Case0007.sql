-- @testpoint: Regress, Function, DDL_Domain
-- @owner: lidiankun

--测试用例7: 测试域在数组类型上的应用。预期结果：成功
--Step1: 创建域
CREATE DOMAIN domainint4arr INT4[1];
CREATE DOMAIN domainchar4arr VARCHAR(4)[2][3];

--Step2: 创建使用域的表
CREATE TABLE domarrtest (
    testint4arr domainint4arr,
    testchar4arr domainchar4arr
);

--Step3: 插入数据（部分应失败）
INSERT INTO domarrtest VALUES ('{2,2}', '{{"a","b"},{"c","d"}}');
INSERT INTO domarrtest VALUES ('{{2,2},{2,2}}', '{{"a","b"}}');
INSERT INTO domarrtest VALUES ('{2,2}', '{{"a","b"},{"c","d"},{"e","f"}}');
INSERT INTO domarrtest VALUES ('{2,2}', '{{"a"},{"c"}}');
INSERT INTO domarrtest VALUES (NULL, '{{"a","b","c"},{"d","e","f"}}');
INSERT INTO domarrtest VALUES (NULL, '{{"toolong","b","c"},{"d","e","f"}}'); -- 失败，varchar超长



