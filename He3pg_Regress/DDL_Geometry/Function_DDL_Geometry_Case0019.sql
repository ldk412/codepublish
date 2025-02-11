-- @testpoint: Regress, Function, DDL_Geometry
-- @owner: zhangwenlin 
-- 用例描述：将BOX_TBL表中的盒子转换为多边形。

-- Step1：将盒子转换为多边形，成功
SELECT '' AS four, polygon(f1)
FROM BOX_TBL;