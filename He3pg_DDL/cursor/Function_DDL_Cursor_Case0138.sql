--  @owner: liangxiaohai
--  @testpoint:结合存储过程，隐式游标，结合insert into语句，属性%ISOPEN的使用；

-- 前置条件
DROP TABLE IF EXISTS cur_test_138;
CREATE TABLE cur_test_138 (
    c_id INT,
    c_num INT,
    c_name VARCHAR(10),
    c_city VARCHAR(10),
    c_add VARCHAR(20)
);
INSERT INTO cur_test_138 VALUES
(1, 18, 'Allen', 'Beijing', 'AAAAABAAAAA'),
(2, 368, 'Bob', 'Shanghai', 'AAAAACAAAAA'),
(3, 59, 'Cathy', 'Shenzhen', 'AAAAADAAAAA'),
(4, 96, 'David', 'Suzhou', 'AAAAAEAAAAA'),
(5, 17, 'Edrwd', 'Fenghuang', 'AAAAAFAAAAA'),
(6, 253, 'Fendi', 'Changsha', 'AAAAAGAAAAA');

-- 创建存储过程，结合insert into语句，隐式游标属性%ISOPEN，取值总为False(默认执行完SQL后立马关闭)，不会影响下一步语句执行结果；
DROP PROCEDURE IF EXISTS cursor_ftest_138;
CREATE OR REPLACE PROCEDURE cursor_ftest_138()
LANGUAGE plpgsql
AS $$
BEGIN
    INSERT INTO cur_test_138 (c_id) VALUES (7);
    -- 由于隐式游标在执行后立即关闭，因此不会执行以下 UPDATE 语句
    IF FALSE THEN
        UPDATE cur_test_138 SET c_add = 'ABCDEFG' WHERE c_id = 7;
    END IF;
END;
$$;

-- 调用存储过程
CALL cursor_ftest_138();

-- 查询结果
SELECT * FROM cur_test_138 WHERE c_id = 7;

-- 清理环境
DROP TABLE cur_test_138;
DROP PROCEDURE cursor_ftest_138;
