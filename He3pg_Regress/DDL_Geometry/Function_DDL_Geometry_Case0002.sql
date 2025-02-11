-- @testpoint: Regress, Function, DDL_Geometry
-- @owner: zhangwenlin 
-- 用例描述：查询CIRCLE_TBL表中几何对象的中心点。
-- Step1：创建表
DROP TABLE IF EXISTS CIRCLE_TBL;
CREATE TABLE CIRCLE_TBL (
                            id SERIAL PRIMARY KEY,
                            f1 CIRCLE
);

-- Step2：插入测试数据
INSERT INTO CIRCLE_TBL (f1) VALUES
                                ('<(0,0),1>'),  -- 半径为1的圆，中心在原点
                                ('<(2,2),2>'),  -- 半径为2的圆，中心在(2,2)
                                ('<(-1,-1),3>'), -- 半径为3的圆，中心在(-1,-1)
                                ('<(5,5),0.5>'), -- 半径为0.5的圆，中心在(5,5)
                                ('<(0,0),5>');   -- 半径为5的圆，中心在原点
-- Step1：查询CIRCLE_TBL表中几何对象的中心点，成功
SELECT '' AS six, point(f1) AS center
FROM CIRCLE_TBL;

-- Step2：查询CIRCLE_TBL表中几何对象的中心点（使用@@操作符），成功
SELECT '' AS six, (@@ f1) AS center
FROM CIRCLE_TBL;