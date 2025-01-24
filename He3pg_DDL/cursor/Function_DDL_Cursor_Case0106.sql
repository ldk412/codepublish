--  @owner: liangxiaohai
--  @testpoint:结合存储过程，显式游标，定义静态游标，提取游标到匹配的变量类型；

-- 前置条件
DROP TABLE IF EXISTS cur_test_106;
CREATE TABLE cur_test_106 (
    c_id INT,
    c_num INT,
    c_name VARCHAR(10),
    c_city VARCHAR(10),
    c_add VARCHAR(20)
);
INSERT INTO cur_test_106 VALUES
(1, 18, 'Allen', 'Beijing', 'AAAAABAAAAA'),
(2, 368, 'Bob', 'Shanghai', 'AAAAACAAAAA'),
(3, 59, 'Cathy', 'Shenzhen', 'AAAAADAAAAA'),
(4, 96, 'David', 'Suzhou', 'AAAAAEAAAAA'),
(5, 17, 'Edrwd', 'Fenghuang', 'AAAAAFAAAAA'),
(6, 253, 'Fendi', 'Changsha', 'AAAAAGAAAAA');

-- 创建存储过程，显式游标的使用，提取游标到匹配的变量类型；
DROP PROCEDURE IF EXISTS cursor_ftest_106;
CREATE OR REPLACE PROCEDURE cursor_ftest_106()
LANGUAGE plpgsql
AS $$
DECLARE
    fet_city VARCHAR(10);
    c106 CURSOR FOR SELECT c_city FROM cur_test_106 WHERE c_id <= 5;
BEGIN
    OPEN c106;
    FETCH c106 INTO fet_city;
    RAISE INFO 'fetch results:%', fet_city;
    CLOSE c106;
END;
$$;

CALL cursor_ftest_106();

DROP TABLE cur_test_106;
DROP PROCEDURE cursor_ftest_106;
