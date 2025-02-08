-- @testpoint: Regress, Function, Transaction_Hs_Standby_Allowed
-- @owner: zhongshikang
-- 创建表 hs1
CREATE TABLE hs1 (
id integer PRIMARY KEY,
data text
);
-- 插入数据
INSERT INTO hs1 (id, data) VALUES
    (1, 'data1');
-- 查询表 hs1 的行数
SELECT count(*) AS should_be_1 FROM hs1;
-- 预期：成功查询，返回 1 行
-- 结果：
--  should_be_1
-- -------------
--            1
-- (1 row)