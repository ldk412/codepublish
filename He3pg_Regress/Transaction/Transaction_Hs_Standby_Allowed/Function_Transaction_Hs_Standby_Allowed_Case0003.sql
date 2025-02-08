-- @testpoint: Regress, Function, Transaction_Hs_Standby_Allowed
-- @owner: zhongshikang
-- 创建表 hs3
CREATE TABLE hs3 (
id integer PRIMARY KEY,
data text
);

-- 插入数据
INSERT INTO hs3 (id, data) VALUES
(1, 'data1'),(2, 'data2'),(3, 'data3');
-- 查询表 hs3 的行数
SELECT count(*) AS should_be_3 FROM hs3;
-- 预期：成功查询，返回 3 行
-- 结果：
--  should_be_3
-- -------------
--            3
-- (1 row)