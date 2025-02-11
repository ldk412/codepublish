-- @testpoint: Regress, Function, DDL_Geometry
-- @owner: zhangwenlin
-- 用例描述：从不同几何对象创建圆形。
-- Step1：从多边形创建圆形（仅顶点数大于等于3的多边形），成功
SELECT '' AS two, circle(f1)
FROM POLYGON_TBL
WHERE (# f1) >= 3;