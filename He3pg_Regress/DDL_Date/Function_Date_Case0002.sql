-- @testpoint: Regress, Function, Date
-- @owner: zhangtao 
-- 设置搜索路径
SET search_path = collate_tests;



-- 查询所有日期数据，成功
SELECT f1 AS "Fifteen" FROM DATE_TBL;

-- 查询1999年12月31日之前的日期，成功
SELECT f1 AS "Nine" FROM DATE_TBL WHERE f1 < '2000-01-01';

-- 查询2000年1月1日到2001年1月1日之间的日期，成功
SELECT f1 AS "Three" FROM DATE_TBL
  WHERE f1 BETWEEN '2000-01-01' AND '2001-01-01';