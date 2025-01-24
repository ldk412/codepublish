--  @owner: liangxiaohai
--  @testpoint:结合存储过程，隐式游标，结合select语句，属性%ISOPEN的使用；

-- 前置条件
DROP TABLE IF EXISTS cur_test_146;
CREATE TABLE cur_test_146 (
    c_id INT,
    c_num INT,
    c_name VARCHAR(10),
    c_city VARCHAR(10),
    c_add VARCHAR(20)
);
INSERT INTO cur_test_146 VALUES
(1, 18, 'Allen', 'Beijing', 'AAAAABAAAAA'),
(2, 368, 'Bob', 'Shanghai', 'AAAAACAAAAA'),
(3, 59, 'Cathy', 'Shenzhen', 'AAAAADAAAAA'),
(4, 96, 'David', 'Suzhou', 'AAAAAEAAAAA'),
(5, 17, 'Edrwd', 'Fenghuang', 'AAAAAFAAAAA'),
(6, 253, 'Fendi', 'Changsha', 'AAAAAGAAAAA');

-- 创建存储过程，结合select语句，隐式游标属性%ISOPEN,取值总为False(默认执行完SQL后立马关闭)，不会影响下一步语句执行结果；
DROP PROCEDURE IF EXISTS cursor_ftest_146;
CREATE OR REPLACE PROCEDURE cursor_ftest_146()
LANGUAGE plpgsql
AS $$
DECLARE
    sql_str TEXT;
BEGIN
    sql_str := 'SELECT * FROM cur_test_146 WHERE c_id < 3';
    EXECUTE sql_str;
    -- 隐式游标在执行完 SQL 后立即关闭，因此 %ISOPEN 总是为 FALSE
    IF FALSE THEN
        DELETE FROM cur_test_146 WHERE c_id <= 3;
    END IF;
END;
$$;

-- 调用存储过程
CALL cursor_ftest_146();

-- 查询结果
SELECT * FROM cur_test_146;

-- 清理环境
DROP TABLE cur_test_146;
DROP PROCEDURE cursor_ftest_146;
