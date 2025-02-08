-- @testpoint: Regress, Function, Line
-- @owner: chenxumei

-- 测试用例18：验证两条直线的交点计算
-- 用例描述：验证两条直线的交点计算是否正确。
SELECT line '[(0,0),(1,1)]' # line '[(1,0),(2,1)]';
SELECT line '[(0,0),(1,1)]' # line '[(1,0),(1,1)]';
-- 预期结果：返回两条直线的交点。如果两条直线相交，则返回交点的坐标；如果两条直线平行或重合，则返回NULL。

