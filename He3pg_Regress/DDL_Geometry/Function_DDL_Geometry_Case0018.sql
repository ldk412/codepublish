-- @testpoint: Regress, Function, DDL_Geometry
-- @owner: zhangwenlin 
-- 用例描述：查询POLYGON_TBL表中的多边形的点数和多边形。

-- Step1：查询多边形的点数和多边形，成功
SELECT '' AS four, npoints(f1) AS npoints, f1 AS polygon
FROM POLYGON_TBL;