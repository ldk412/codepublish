-- @testpoint: Regress, Function, DDL_Geometry
-- @owner: zhangwenlin 
用例描述：计算POINT_TBL表中的点到CIRCLE_TBL表中的圆形的距离。

-- Step1：计算点到圆形的距离，成功
SELECT '' AS twentyfour, c1.f1 AS circle, p1.f1 AS point, (p1.f1 <-> c1.f1) AS distance
FROM CIRCLE_TBL c1, POINT_TBL p1
WHERE (p1.f1 <-> c1.f1) > 0
ORDER BY distance, area(c1.f1), p1.f1[0];