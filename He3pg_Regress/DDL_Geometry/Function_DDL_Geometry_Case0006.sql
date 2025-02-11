-- @testpoint: Regress, Function, DDL_Geometry
-- @owner: zhangwenlin 
-- 用例描述：计算POINT_TBL表中的点到CIRCLE_TBL表中的圆形的距离。
DROP TABLE IF EXISTS LSEG_TBL;
-- 创建 LSEG_TBL 表
CREATE TABLE LSEG_TBL (
                          id SERIAL PRIMARY KEY,
                          s LSEG
);

-- 插入测试数据
INSERT INTO LSEG_TBL (s) VALUES
                             ('[(0,0),(1,1)]'),  -- 从原点到(1,1)的线段
                             ('[(2,2),(4,4)]'),  -- 从(2,2)到(4,4)的线段
                             ('[(-1,-1),(1,1)]'), -- 从(-1,-1)到(1,1)的线段
                             ('[(0,0),(0,5)]'),  -- 垂直线段
                             ('[(0,0),(5,0)]'),  -- 水平线段
                             ('[(10,10),(20,20)]'), -- 较长的线段
                             ('[(3,4),(3,4)]');  -- 退化的线段（起点和终点相同）

-- 创建 POINT_TBL 表
DROP TABLE IF EXISTS POINT_TBL;
CREATE TABLE POINT_TBL (
                           id SERIAL PRIMARY KEY,
                           f1 POINT
);

-- 插入测试数据
INSERT INTO POINT_TBL (f1) VALUES
                               ('(0,0)'),  -- 原点
                               ('(1,1)'),  -- 单位点
                               ('(-1,-1)'), -- 负方向单位点
                               ('(5,5)'),  -- 较远的点
                               ('(10,10)'), -- 更远的点
                               ('(0,5)'),  -- y轴上的点
                               ('(5,0)');  -- x轴上的点



-- Step1：计算点到圆形的距离，成功
SELECT '' AS twentyfour, c1.f1 AS circle, p1.f1 AS point, (p1.f1 <-> c1.f1) AS distance
FROM CIRCLE_TBL c1, POINT_TBL p1
WHERE (p1.f1 <-> c1.f1) > 0
ORDER BY distance, area(c1.f1), p1.f1[0];