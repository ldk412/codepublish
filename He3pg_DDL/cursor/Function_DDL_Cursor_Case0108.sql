--  @owner: liangxiaohai
--  @testpoint:结合存储过程，显式游标，定义静态游标，提取同一游标到多个变量；

-- 前置条件
DROP TABLE IF EXISTS cur_test_108;
CREATE TABLE cur_test_108 (
    c_id INT,
    c_num INT,
    c_name VARCHAR(10),
    c_city VARCHAR(10),
    c_add VARCHAR(20)
);
INSERT INTO cur_test_108 VALUES
(1, 18, 'Allen', 'Beijing', 'AAAAABAAAAA'),
(2, 368, 'Bob', 'Shanghai', 'AAAAACAAAAA'),
(3, 59, 'Cathy', 'Shenzhen', 'AAAAADAAAAA'),
(4, 96, 'David', 'Suzhou', 'AAAAAEAAAAA'),
(5, 17, 'Edrwd', 'Fenghuang', 'AAAAAFAAAAA'),
(6, 253, 'Fendi', 'Changsha', 'AAAAAGAAAAA');

-- 创建存储过程，显式游标的使用，提取同一游标到多个变量；
DROP PROCEDURE IF EXISTS cursor_ftest_108;
CREATE OR REPLACE PROCEDURE cursor_ftest_108()
LANGUAGE plpgsql
AS $$
DECLARE
    fet_city1 VARCHAR(10);
    fet_city2 VARCHAR(10);
    fet_city3 VARCHAR(10);
    fet_city4 VARCHAR(10);
    c108 CURSOR FOR SELECT c_city FROM cur_test_108 WHERE c_id <= 3;
BEGIN
    OPEN c108;
    FETCH c108 INTO fet_city1;
    FETCH c108 INTO fet_city2;
    FETCH c108 INTO fet_city3;
    FETCH c108 INTO fet_city4; -- 第四次 FETCH 将会失败，因为游标中只有 3 条记录
    RAISE INFO 'fetch results1:%', fet_city1;
    RAISE INFO 'fetch results2:%', fet_city2;
    RAISE INFO 'fetch results3:%', fet_city3;
    RAISE INFO 'fetch results4:%', fet_city4;
    CLOSE c108;
END;
$$;

CALL cursor_ftest_108();

DROP TABLE cur_test_108;
DROP PROCEDURE cursor_ftest_108;
