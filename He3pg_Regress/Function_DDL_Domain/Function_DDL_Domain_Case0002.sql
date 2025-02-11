-- @testpoint: Regress, Function, DDL_Domain
-- @owner: lidiankun

--测试用例2: 测试域的输入和强制转换。预期结果：成功
--Step1: 创建域
CREATE DOMAIN domainvarchar VARCHAR(5);
CREATE DOMAIN domainnumeric NUMERIC(8,2);
CREATE DOMAIN domainint4 INT4;
CREATE DOMAIN domaintext TEXT;

--Step2: 测试显式强制转换
SELECT CAST('123456' AS domainvarchar); -- 应截断
SELECT CAST('12345' AS domainvarchar);

--Step3: 创建使用域的表
CREATE TABLE basictest (
    testint4 domainint4,
    testtext domaintext,
    testvarchar domainvarchar,
    testnumeric domainnumeric
);

--Step4: 插入数据（部分应失败）
INSERT INTO basictest VALUES ('88', 'haha', 'short', '123.12'); -- 成功
INSERT INTO basictest VALUES ('88', 'haha', 'short text', '123.12'); -- 失败，varchar超长
INSERT INTO basictest VALUES ('88', 'haha', 'short', '123.1212'); -- 成功，数值截断



