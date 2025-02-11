-- @testpoint: Regress, Function, DDL_Geometry
-- @owner: zhangwenlin 
用例描述：查询CIRCLE_TBL表中几何对象的中心点。

-- Step1：查询CIRCLE_TBL表中几何对象的中心点，成功
SELECT '' AS six, point(f1) AS center
FROM CIRCLE_TBL;

-- Step2：查询CIRCLE_TBL表中几何对象的中心点（使用@@操作符），成功
SELECT '' AS six, (@@ f1) AS center
FROM CIRCLE_TBL;