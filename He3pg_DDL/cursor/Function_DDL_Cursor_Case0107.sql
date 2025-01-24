--  @owner: liangxiaohai
-- @testpoint: 结合存储过程，显式游标，定义静态游标，提取游标到不匹配的变量类型，合理报错；


-- 前置条件
DROP TABLE IF EXISTS cur_test_107;
CREATE TABLE cur_test_107 (
    c_id INT,
    c_num INT,
    c_name VARCHAR(10),
    c_city VARCHAR(10),
    c_add VARCHAR(20)
);
INSERT INTO cur_test_107 VALUES
(1, 18, 'Allen', 'Beijing', 'AAAAABAAAAA'),
(2, 368, 'Bob', 'Shanghai', 'AAAAACAAAAA'),
(3, 59, 'Cathy', 'Shenzhen', 'AAAAADAAAAA'),
(4, 96, 'David', 'Suzhou', 'AAAAAEAAAAA'),
(5, 17, 'Edrwd', 'Fenghuang', 'AAAAAFAAAAA'),
(6, 253, 'Fendi', 'Changsha', 'AAAAAGAAAAA');

-- 创建存储过程，显式游标的使用，提取游标到不匹配的变量类型；
DROP PROCEDURE IF EXISTS cursor_ftest_107;
CREATE OR REPLACE PROCEDURE cursor_ftest_107()
LANGUAGE plpgsql
AS $$
DECLARE
    fet_city BIGINT; -- 变量类型与游标返回的列类型不匹配
    c107 CURSOR FOR SELECT c_city FROM cur_test_107 WHERE c_id <= 5;
BEGIN
    OPEN c107;
    FETCH c107 INTO fet_city; -- 这里会报错，因为类型不匹配
    RAISE INFO 'fetch results:%', fet_city;
    CLOSE c107;
END;
$$;

CALL cursor_ftest_107();

DROP TABLE cur_test_107;
DROP PROCEDURE cursor_ftest_107;
