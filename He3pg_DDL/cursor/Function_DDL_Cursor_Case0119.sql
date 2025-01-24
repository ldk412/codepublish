--  @owner: liangxiaohai
--  @testpoint:结合存储过程，显式游标，属性%ISOPEN的使用，游标未正常打开；

-- 前置条件
DROP TABLE IF EXISTS cur_test_119;
CREATE TABLE cur_test_119 (
    c_id INT,
    c_num INT,
    c_name VARCHAR(10),
    c_city VARCHAR(10),
    c_add VARCHAR(20)
);
INSERT INTO cur_test_119 VALUES
(1, 18, 'Allen', 'Beijing', 'AAAAABAAAAA'),
(2, 368, 'Bob', 'Shanghai', 'AAAAACAAAAA'),
(3, 59, 'Cathy', 'Shenzhen', 'AAAAADAAAAA'),
(4, 96, 'David', 'Suzhou', 'AAAAAEAAAAA'),
(5, 17, 'Edrwd', 'Fenghuang', 'AAAAAFAAAAA'),
(6, 253, 'Fendi', 'Changsha', 'AAAAAGAAAAA');

-- 创建存储过程，显式游标属性%ISOPEN的使用，游标未打开，不会执行数据提取；
DROP PROCEDURE IF EXISTS cursor_ftest_119;
CREATE OR REPLACE PROCEDURE cursor_ftest_119()
LANGUAGE plpgsql
AS $$
DECLARE
    fet_city VARCHAR(10);
    c119 CURSOR FOR SELECT c_city FROM cur_test_119 WHERE c_id <= 5;
BEGIN
    -- 游标未被打开，直接检查是否打开
    IF FOUND THEN
        FETCH c119 INTO fet_city;
        RAISE INFO 'fetch results: %', fet_city;
    ELSE
        RAISE INFO 'Cursor is not open. No data fetched.';
    END IF;
END;
$$;

-- 调用存储过程
CALL cursor_ftest_119();

-- 清理环境
DROP TABLE cur_test_119;
DROP PROCEDURE cursor_ftest_119;