-- @testpoint: Regress, Function, DQL_Select_into, 创建列名数量少于查询列数的表（WITH NO DATA）
-- @owner: sunhuiying

-- 每次运行前清理环境
DROP TABLE IF EXISTS ctas_base;
DROP TABLE IF EXISTS ctas_nodata_4;

-- 创建基础表
CREATE TABLE ctas_base (i int, j int);
INSERT INTO ctas_base VALUES (1, 2);

-- 创建表并指定列名（正确，列数少于查询列数）且使用 WITH NO DATA
CREATE TABLE ctas_nodata_4 (ii) AS SELECT i, j FROM ctas_base WITH NO DATA;

-- 验证表数据
SELECT * FROM ctas_nodata_4; -- 期待输出：0行数据

-- 清理表
DROP TABLE ctas_base;
DROP TABLE ctas_nodata_4;