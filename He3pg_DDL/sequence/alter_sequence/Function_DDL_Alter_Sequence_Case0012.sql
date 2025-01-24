-- @owner:ruanxiaodong

-- @testpoint: 不支持在事务、函数和存储过程中使用 合理报错

-- 创建序列
DROP SEQUENCE IF EXISTS test_seq_012;
CREATE SEQUENCE test_seq_012;


-- 不支持在事务中使用
BEGIN;
ALTER SEQUENCE test_seq_012 CACHE 5;
END;
-- /


-- 获取序列的下一个值
SELECT nextval('test_seq_012');

-- 不支持在函数中使用
CREATE OR REPLACE FUNCTION fun_seq_012() RETURNS INT
AS $$
BEGIN
    ALTER SEQUENCE test_seq_012 CACHE 10;
    RETURN 1;
END;
$$ LANGUAGE plpgsql;

-- 调用函数
SELECT fun_seq_012();


-- 获取序列的下一个值
SELECT nextval('test_seq_012');

-- 不支持在存储过程中使用
CREATE OR REPLACE PROCEDURE pro_seq_012()
LANGUAGE plpgsql
AS $$
BEGIN
    ALTER SEQUENCE test_seq_012 CACHE 15;
END;
$$;

-- 调用存储过程
CALL pro_seq_012();


-- 获取序列的下一个值
SELECT nextval('test_seq_012');


-- 获取序列的下一个值
SELECT nextval('test_seq_012');

-- 清理环境
DROP SEQUENCE IF EXISTS test_seq_012;
DROP FUNCTION IF EXISTS fun_seq_012;
DROP PROCEDURE IF EXISTS pro_seq_012;