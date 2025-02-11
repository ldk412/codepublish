-- @testpoint: Regress, Function, DDL_Geometry
-- @owner: zhangwenlin 
-- 用例描述：将CIRCLE_TBL表中的圆形转换为盒子。

-- Step1：将圆形转换为盒子，成功
SELECT '' AS six, box(f1) AS box
FROM CIRCLE_TBL;