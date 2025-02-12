-- @testpoint: Regress, Function, DDL_Geometry
-- @owner: zhangwenlin 
-- 用例描述：查询POLYGON_TBL表中几何对象的中心点，仅选择顶点数大于2的多边形。
DROP TABLE IF EXISTS POLYGON_TBL;
-- Step1：创建表
CREATE TABLE POLYGON_TBL (
                             id SERIAL PRIMARY KEY,
                             f1 POLYGON
);

-- Step2：插入测试数据
INSERT INTO POLYGON_TBL (f1) VALUES
                                 ('((0,0),(1,0),(1,1),(0,1))'),  -- 单位正方形
                                 ('((2,2),(4,2),(4,4),(2,4))'),  -- 较大的正方形
                                 ('((-1,-1),(1,-1),(1,1),(-1,1))'), -- 包含原点的正方形
                                 ('((0,0),(0,0))'),  -- 退化的多边形（仅两个点，无效）
                                 ('((10,10),(20,10),(20,20),(10,20))'), -- 较大的正方形
                                 ('((0,0),(1,1),(2,0))'); -- 三角形
-- Step1：查询POLYGON_TBL表中几何对象的中心点，成功
SELECT '' AS two, (@@ f1) AS center
FROM POLYGON_TBL
WHERE (# f1) > 2;