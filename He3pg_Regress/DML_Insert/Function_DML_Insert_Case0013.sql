-- @testpoint: Regress, Function, DML_Insert
-- @owner: zhangrongzhen 
-- 测试用例13：插入数据到数组字段时使用 DEFAULT，失败
INSERT INTO inserttest (f2[1], f2[2]) VALUES (1, DEFAULT);
-- 预期错误：ERROR:  cannot set an array element to DEFAULT

