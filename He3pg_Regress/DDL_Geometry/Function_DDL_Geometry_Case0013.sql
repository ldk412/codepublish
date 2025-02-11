-- @testpoint: Regress, Function, DDL_Geometry
-- @owner: zhangwenlin 
用例描述：查询PATH_TBL表中的路径的点数和路径。

-- Step1：查询路径的点数和路径，成功
SELECT '' AS eight, npoints(f1) AS npoints, f1 AS path
FROM PATH_TBL;