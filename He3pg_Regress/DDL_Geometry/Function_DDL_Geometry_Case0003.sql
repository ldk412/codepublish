-- @testpoint: Regress, Function, DDL_Geometry
-- @owner: zhangwenlin 
用例描述：查询POLYGON_TBL表中几何对象的中心点，仅选择顶点数大于2的多边形。

-- Step1：查询POLYGON_TBL表中几何对象的中心点，成功
SELECT '' AS two, (@@ f1) AS center
FROM POLYGON_TBL
WHERE (# f1) > 2;