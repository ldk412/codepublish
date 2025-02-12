-- @testpoint: Regress, Function, DQL_Select_into, 创建列名数量少于查询列数的表
-- @owner: sunhuiying

-- 每次运行前清理环境
DROP TABLE IF EXISTS ctas_base;
DROP TABLE IF EXISTS ctas_nodata_3;

-- 创建基础表
CREATE TABLE ctas_base (i int, j int);
INSERT INTO ctas_base VALUES (1, 2);

-- 创建表并指定列名（正确，但列数少于查询列数）
CREATE TABLE ctas_nodata_3 (ii) AS SELECT i, j FROM ctas_base;

-- 验证表数据
SELECT * FROM ctas_nodata_3; -- 期待输出：1行数据，但仅显示 `ii` 列

-- 清理表
DROP TABLE ctas_base;
DROP TABLE ctas_nodata_3;