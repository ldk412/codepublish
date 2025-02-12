-- @testpoint: Regress, Function, DDL_Geometry
-- @owner: zhangwenlin 
-- 用例描述：将POLYGON_TBL表中的多边形转换为路径。

-- Step1：将多边形转换为路径，成功
SELECT '' AS four, path(f1)
FROM POLYGON_TBL;