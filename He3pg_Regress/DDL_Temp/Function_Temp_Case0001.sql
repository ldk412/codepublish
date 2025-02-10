-- @testpoint: Regress, Function, Temp
-- @owner: zhangtao 
-- 用例描述：创建普通表和索引，然后创建同名临时表和索引

-- 创建普通表，成功
CREATE TABLE temptest(col int);

-- 创建普通表的索引，成功
CREATE INDEX i_temptest ON temptest(col);

-- 创建同名临时表，成功
CREATE TEMP TABLE temptest(tcol int);

-- 创建临时表的索引，成功
CREATE INDEX i_temptest ON temptest(tcol);

-- 查询临时表数据，成功
SELECT * FROM temptest;

-- 删除临时表的索引，成功
DROP INDEX i_temptest;

-- 删除临时表，成功
DROP TABLE temptest;

-- 查询普通表数据，成功
SELECT * FROM temptest;

-- 删除普通表的索引，成功
DROP INDEX i_temptest;

-- 删除普通表，成功
DROP TABLE temptest;