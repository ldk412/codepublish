-- @testpoint: Regress, Function, DQL_Select_into, SELECT INTO 基本用法
-- @owner: sunhuiying

-- 创建示例表 onek
CREATE TABLE onek (unique1 int, unique2 int, stringu1 char(8));

-- 插入测试数据
INSERT INTO onek VALUES (1, 2, '00000000');
INSERT INTO onek VALUES (2, 3, '00000001');

--step1：创建临时表并插入数据；expect：成功
DROP TABLE IF EXISTS sitmp1;
SELECT *
INTO TABLE sitmp1
FROM onek
WHERE onek.unique1 < 2;

-- 验证表创建成功
SELECT * FROM sitmp1;
-- expect：返回符合条件的数据（unique1 < 2）

-- 清理表
DROP TABLE sitmp1;