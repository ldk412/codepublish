-- @testpoint: Regress, Function, Transaction_Hs_Standby_Allowed
-- @owner: zhongshikang
-- 创建表 hs2
CREATE TABLE hs2 (
id integer PRIMARY KEY,
data text
);

-- 插入数据
INSERT INTO hs2 (id, data) VALUES
(1, 'data1'),(2, 'data2');
-- 查询表 hs2 的行数
SELECT count(*) AS should_be_2 FROM hs2;
-- 预期：成功查询，返回 2 行
-- 结果：
--  should_be_2
-- -------------
--            2
-- (1 row)