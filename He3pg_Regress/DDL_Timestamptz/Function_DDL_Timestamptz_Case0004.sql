-- @testpoint: Regress, Function, DDL_Timestamptz
-- @owner: chaiziqi

-- 测试用例4：插入特殊值，预期成功
TRUNCATE TIMESTAMPTZ_TBL;

INSERT INTO TIMESTAMPTZ_TBL VALUES ('-infinity');
INSERT INTO TIMESTAMPTZ_TBL VALUES ('infinity');
INSERT INTO TIMESTAMPTZ_TBL VALUES ('epoch');
