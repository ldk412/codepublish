--  @owner: liangxiaohai
--  @testpoint:结合存储过程，显式游标，定义静态游标，提取多个游标到同一变量；

-- 前置条件
DROP TABLE IF EXISTS cur_test_109;
CREATE TABLE cur_test_109 (
    c_id INT,
    c_num INT,
    c_name VARCHAR(10),
    c_city VARCHAR(10),
    c_add VARCHAR(20)
);
INSERT INTO cur_test_109 VALUES
(1, 18, 'Allen', 'Beijing', 'AAAAABAAAAA'),
(2, 368, 'Bob', 'Shanghai', 'AAAAACAAAAA'),
(3, 59, 'Cathy', 'Shenzhen', 'AAAAADAAAAA'),
(4, 96, 'David', 'Suzhou', 'AAAAAEAAAAA'),
(5, 17, 'Edrwd', 'Fenghuang', 'AAAAAFAAAAA'),
(6, 253, 'Fendi', 'Changsha', 'AAAAAGAAAAA');

-- 创建存储过程，显式游标的使用，提取多个游标到同一变量；
DROP PROCEDURE IF EXISTS cursor_ftest_109;
CREATE OR REPLACE PROCEDURE cursor_ftest_109()
LANGUAGE plpgsql
AS $$
DECLARE
    fet_city VARCHAR(20); -- 确保变量长度足够存储 c_add 的值
    c109_1 CURSOR FOR SELECT c_city FROM cur_test_109 WHERE c_id <= 3;
    c109_2 CURSOR FOR SELECT c_add FROM cur_test_109 WHERE c_id >= 5;
BEGIN
    OPEN c109_1;
    OPEN c109_2;
    FETCH c109_1 INTO fet_city;
    RAISE INFO 'fetch results1:%', fet_city;
    FETCH c109_2 INTO fet_city;
    RAISE INFO 'fetch results2:%', fet_city;
    CLOSE c109_1;
    CLOSE c109_2;
END;
$$;

CALL cursor_ftest_109();

DROP TABLE cur_test_109;
DROP PROCEDURE cursor_ftest_109;
