-- @testpoint: Regress, Function, DQL_Select_into, 创建基础表并插入数据
-- @owner: sunhuiying

-- 每次运行前清理环境
DROP TABLE IF EXISTS ctas_base;

-- 创建基础表
CREATE TABLE ctas_base (i int, j int);

-- 插入数据
INSERT INTO ctas_base VALUES (1, 2);

-- 验证表数据
SELECT * FROM ctas_base;

-- 清理表
DROP TABLE ctas_base;