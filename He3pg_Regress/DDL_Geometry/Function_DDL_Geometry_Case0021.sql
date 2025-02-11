-- @testpoint: Regress, Function, DDL_Geometry
-- @owner: zhangwenlin 
-- 用例描述：将CIRCLE_TBL表中的圆形转换为多边形。

-- Step1：将圆形转换为多边形（默认点数），成功
SELECT '' AS six, polygon(f1)
FROM CIRCLE_TBL;

-- Step2：将圆形转换为多边形（指定8个点），成功
SELECT '' AS six, polygon(8, f1)
FROM CIRCLE_TBL;