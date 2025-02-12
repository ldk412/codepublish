-- @testpoint: Regress, Function, DDL_Domain
-- @owner: lidiankun

--测试用例21: 测试域的默认值。预期结果：成功
--Step1: 创建域
CREATE DOMAIN ddef1 INT4 DEFAULT 3;
CREATE DOMAIN ddef2 OID DEFAULT '12';
CREATE DOMAIN ddef3 TEXT DEFAULT 5;
CREATE SEQUENCE ddef4_seq;
CREATE DOMAIN ddef4 INT4 DEFAULT nextval('ddef4_seq');
CREATE DOMAIN ddef5 NUMERIC(8,2) NOT NULL DEFAULT '12.12';

--Step2: 创建使用域的表
CREATE TABLE defaulttest (
    col1 ddef1,
    col2 ddef2,
    col3 ddef3,
    col4 ddef4 PRIMARY KEY,
    col5 ddef1 NOT NULL DEFAULT NULL, -- DEFAULT NULL无效
    col6 ddef2 DEFAULT '88',
    col7 ddef4 DEFAULT 8000,
    col8 ddef5
);

--Step3: 插入数据（部分应失败）
INSERT INTO defaulttest (col4) VALUES (0); -- 失败，col5不允许为NULL
ALTER TABLE defaulttest ALTER COLUMN col5 DROP DEFAULT;
INSERT INTO defaulttest DEFAULT VALUES; -- 成功，插入域的默认值



