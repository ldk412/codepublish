-- @testpoint: Regress, Function, DQL_Select_into, 创建列名数量不一致的表（错误测试）
-- @owner: sunhuiying

--- 每次运行前清理环境
DROP TABLE IF EXISTS ctas_base;
DROP TABLE IF EXISTS ctas_nodata;

-- 创建基础表
CREATE TABLE ctas_base (i int, j int);
INSERT INTO ctas_base VALUES (1, 2);

-- 创建表并指定列名（错误）且使用 WITH NO DATA
CREATE TABLE ctas_nodata (ii, jj, kk) AS SELECT i, j FROM ctas_base WITH NO DATA;

-- 验证错误（无法成功执行）
-- ERROR:  too many column names were specified

-- 清理表
DROP TABLE ctas_base;
DROP TABLE ctas_nodata; -- 可能因报错而不存在