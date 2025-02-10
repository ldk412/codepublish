-- @testpoint: Regress, Function, Temp
-- @owner: zhangtao 
-- 用例描述：测试临时表的SELECT操作
-- 创建普通表，成功
CREATE TABLE temptest(col int);

-- 向普通表插入数据，成功
INSERT INTO temptest VALUES (1);

-- 创建同名临时表，成功
CREATE TEMP TABLE temptest(tcol float);

-- 向临时表插入数据，成功
INSERT INTO temptest VALUES (2.1);

-- 查询临时表数据，成功
SELECT * FROM temptest;

-- 删除临时表，成功
DROP TABLE temptest;

-- 查询普通表数据，成功
SELECT * FROM temptest;

-- 删除普通表，成功
DROP TABLE temptest;