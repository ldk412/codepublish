-- @testpoint: Regress, Function, DDL_Domain
-- @owner: lidiankun

--测试用例63: 测试ALTER DOMAIN .. DEFAULT ..。预期结果：成功
--Step1: 创建表
create domain ddef1 int4 DEFAULT 3;
CREATE TABLE domdeftest (col1 ddef1);

--Step2: 插入数据
INSERT INTO domdeftest DEFAULT VALUES;

--Step3: 查询表数据
SELECT * FROM domdeftest;

--Step4: 修改域的默认值
ALTER DOMAIN ddef1 SET DEFAULT '42';

--Step5: 插入数据
INSERT INTO domdeftest DEFAULT VALUES;

--Step6: 查询表数据
SELECT * FROM domdeftest;

--Step7: 删除域的默认值
ALTER DOMAIN ddef1 DROP DEFAULT;

--Step8: 插入数据
INSERT INTO domdeftest DEFAULT VALUES;

--Step9: 查询表数据
SELECT * FROM domdeftest;




