-- @testpoint: Regress, Function, DDL_Timestamptz
-- @owner: chaiziqi

-- 测试用例5：插入过时的特殊值，预期失败

-- 插入过时的特殊值，预期失败
-- 预期失败：'invalid' 不是有效的特殊值
-- INSERT INTO TIMESTAMPTZ_TBL VALUES ('invalid');
-- 预期失败：'undefined' 不是有效的特殊值
-- INSERT INTO TIMESTAMPTZ_TBL VALUES ('undefined');
-- 预期失败：'current' 不是有效的特殊值
-- INSERT INTO TIMESTAMPTZ_TBL VALUES ('current');

