--  @owner: liangxiaohai
--  @testpoint:结合存储过程，隐式游标，结合delete语句，属性%ISOPEN的使用；

-- 前置条件
DROP TABLE IF EXISTS cur_test_132;
CREATE TABLE cur_test_132 (
    c_id INT,
    c_num INT,
    c_name VARCHAR(10),
    c_city VARCHAR(10),
    c_add VARCHAR(20)
);
INSERT INTO cur_test_132 VALUES
(1, 18, 'Allen', 'Beijing', 'AAAAABAAAAA'),
(2, 368, 'Bob', 'Shanghai', 'AAAAACAAAAA'),
(3, 59, 'Cathy', 'Shenzhen', 'AAAAADAAAAA'),
(4, 96, 'David', 'Suzhou', 'AAAAAEAAAAA'),
(5, 17, 'Edrwd', 'Fenghuang', 'AAAAAFAAAAA'),
(6, 253, 'Fendi', 'Changsha', 'AAAAAGAAAAA');

-- 创建存储过程，结合delete语句，隐式游标属性%ISOPEN，取值总为False(默认执行完SQL后立马关闭)，不会影响下一步语句执行结果；
DROP PROCEDURE IF EXISTS cursor_ftest_132;
CREATE OR REPLACE PROCEDURE cursor_ftest_132()
LANGUAGE plpgsql
AS $$
DECLARE
    fet_num INT := 88;
BEGIN
    DELETE FROM cur_test_132 WHERE c_num >= fet_num;
    -- 由于隐式游标在执行后立即关闭，因此不会执行以下 DELETE 语句
    IF FALSE THEN
        DELETE FROM cur_test_132 WHERE c_id = 3;
    END IF;
END;
$$;

-- 调用存储过程
CALL cursor_ftest_132();

-- 查询结果
SELECT * FROM cur_test_132;

-- 清理环境
DROP TABLE cur_test_132;
DROP PROCEDURE cursor_ftest_132;
