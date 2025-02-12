-- @testpoint: Regress, Function, DDL_Geometry
-- @owner: zhangwenlin 
-- 用例描述：将POINT_TBL表中的点转换为盒子。

-- Step1：将点转换为盒子，成功
SELECT f1::box
FROM POINT_TBL;