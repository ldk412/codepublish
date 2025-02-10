-- @testpoint: Regress, Function, Float8
-- @owner: zhangtao
-- 设置搜索路径
SET search_path = collate_tests;




-- 插入空字符串，预期失败
INSERT INTO FLOAT8_TBL(f1) VALUES ('');  --fail

-- 插入空格，预期失败
INSERT INTO FLOAT8_TBL(f1) VALUES ('     ');  --fail

-- 插入非法字符，预期失败
INSERT INTO FLOAT8_TBL(f1) VALUES ('xyz');  --fail

-- 插入格式错误的数字，预期失败
INSERT INTO FLOAT8_TBL(f1) VALUES ('5.0.0');  --fail

-- 插入格式错误的数字，预期失败
INSERT INTO FLOAT8_TBL(f1) VALUES ('5 . 0');  --fail

-- 插入格式错误的数字，预期失败
INSERT INTO FLOAT8_TBL(f1) VALUES ('5.   0');  --fail

-- 插入格式错误的数字，预期失败
INSERT INTO FLOAT8_TBL(f1) VALUES ('    - 3');  --fail

-- 插入格式错误的数字，预期失败
INSERT INTO FLOAT8_TBL(f1) VALUES ('123           5');  --fail