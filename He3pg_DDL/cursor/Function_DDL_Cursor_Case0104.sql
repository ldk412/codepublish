--  @owner: liangxiaohai
--  @testpoint:结合存储过程，显式游标，定义静态游标，提取同名游标；

-- 前置条件
DROP TABLE IF EXISTS cur_test_104;
CREATE TABLE cur_test_104 (
    c_id INT,
    c_num INT,
    c_name VARCHAR(10),
    c_city VARCHAR(10),
    c_add VARCHAR(20)
);
INSERT INTO cur_test_104 VALUES
(1, 18, 'Allen', 'Beijing', 'AAAAABAAAAA'),
(2, 368, 'Bob', 'Shanghai', 'AAAAACAAAAA'),
(3, 59, 'Cathy', 'Shenzhen', 'AAAAADAAAAA'),
(4, 96, 'David', 'Suzhou', 'AAAAAEAAAAA'),
(5, 17, 'Edrwd', 'Fenghuang', 'AAAAAFAAAAA'),
(6, 253, 'Fendi', 'Changsha', 'AAAAAGAAAAA');

-- 创建存储过程，显式游标的使用,提取同名游标；
DROP PROCEDURE IF EXISTS cursor_ftest_104;
CREATE OR REPLACE PROCEDURE cursor_ftest_104()
LANGUAGE plpgsql
AS $$
DECLARE
    fet_name VARCHAR(10);
    c104 CURSOR FOR SELECT c_name FROM cur_test_104 WHERE c_id <= 5;
BEGIN
    OPEN c104;
    FETCH c104 INTO fet_name;
    RAISE INFO 'fetch results:%', fet_name;
    CLOSE c104;
END;
$$;

CALL cursor_ftest_104();

DROP TABLE cur_test_104;
DROP PROCEDURE cursor_ftest_104;