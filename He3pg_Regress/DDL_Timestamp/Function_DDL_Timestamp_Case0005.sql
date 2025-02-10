-- @testpoint: Regress, Function, DDL_Timestamp
-- @owner: chaiziqi

-- 测试用例5：插入过时的特殊值，预期失败
-- 预期失败：'invalid' 不是有效的特殊值
INSERT INTO TIMESTAMP_TBL VALUES ('invalid1');
-- 预期失败：'undefined' 不是有效的特殊值
-- INSERT INTO TIMESTAMP_TBL VALUES ('undefined');
-- 预期失败：'current' 不是有效的特殊值
-- INSERT INTO TIMESTAMP_TBL VALUES ('current');

