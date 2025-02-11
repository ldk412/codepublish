-- @testpoint: Regress, Function, DDL_Geometry
-- @owner: zhangwenlin 
-- 用例描述：从不同几何对象创建圆形。

-- Step1：从点创建圆形，成功
SELECT '' AS six, circle(f1, 50.0)
FROM POINT_TBL;

-- Step2：从盒子创建圆形，成功
SELECT '' AS four, circle(f1)
FROM BOX_TBL;
