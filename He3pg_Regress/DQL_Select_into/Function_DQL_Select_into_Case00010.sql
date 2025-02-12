-- @testpoint: Regress, Function, DQL_Select_into, 创建列名数量一致的表
-- @owner: sunhuiying

-- 每次运行前清理环境
DROP TABLE IF EXISTS ctas_base;
DROP TABLE IF EXISTS ctas_nodata;

-- 创建基础表
CREATE TABLE ctas_base (i int, j int);
INSERT INTO ctas_base VALUES (1, 2);

-- 创建表并指定列名（正确）
CREATE TABLE ctas_nodata (ii, jj) AS SELECT i, j FROM ctas_base;

-- 验证表数据
SELECT * FROM ctas_nodata; -- 期待输出：1行数据

-- 清理表
DROP TABLE ctas_base;
DROP TABLE ctas_nodata;