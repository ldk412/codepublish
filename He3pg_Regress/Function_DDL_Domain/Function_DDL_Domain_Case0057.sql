-- @testpoint: Regress, Function, DDL_Domain
-- @owner: lidiankun

--测试用例57: 测试域的NOT NULL约束。预期结果：成功
--Step1: 创建域
CREATE DOMAIN dnotnull VARCHAR(15) NOT NULL;
CREATE DOMAIN dnull VARCHAR(15);

--Step2: 创建使用域的表
CREATE TABLE nulltest (
    col1 dnotnull,
    col2 dnotnull NULL, -- NOT NULL在域中不能被覆盖
    col3 dnull NOT NULL,
    col4 dnull,
    col5 dnotnull CHECK (col5 IN ('c', 'd'))
);

--Step3: 插入数据（部分应失败）
INSERT INTO nulltest DEFAULT VALUES; -- 失败，col1和col2不允许为NULL
INSERT INTO nulltest VALUES ('a', 'b', 'c', 'd', 'c'); -- 成功
INSERT INTO nulltest VALUES ('a', 'b', 'c', 'd', NULL); -- 失败，col5不允许为NULL
INSERT INTO nulltest VALUES ('a', 'b', 'c', 'd', 'a'); -- 失败，col5违反CHECK约束



