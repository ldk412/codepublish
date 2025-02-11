-- @testpoint: Regress, Function, DDL_Geometry
-- @owner: zhangwenlin 
用例描述：查询BOX_TBL表中几何对象的中心点。

-- Step1：查询BOX_TBL表中几何对象的中心点，成功
SELECT '' AS four, center(f1) AS center
FROM BOX_TBL;

-- Step2：查询BOX_TBL表中几何对象的中心点（使用@@操作符），成功
SELECT '' AS four, (@@ f1) AS center
FROM BOX_TBL;