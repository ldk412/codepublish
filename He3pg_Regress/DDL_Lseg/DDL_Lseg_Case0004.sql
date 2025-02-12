-- @testpoint: Regress, Function, Lseg
-- @owner: chenxumei

-- 测试用例4：验证lseg类型的距离计算
-- 用例描述：验证lseg类型的距离计算是否正确，计算字段s与'[(1,2),(3,4)]'的距离，并筛选距离小于10的记录
SELECT * FROM LSEG_TBL WHERE (s <-> lseg '[(1,2),(3,4)]') < 10;
-- 预期结果：返回表中所有满足条件的记录，即字段s与'[(1,2),(3,4)]'的距离小于10

