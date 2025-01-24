--  @owner: liangxiaohai
--  @testpoint:结合存储过程，隐式游标，结合update语句，属性%NOTFOUND的使用；

-- 前置条件
DROP TABLE IF EXISTS cur_test_124;
CREATE TABLE cur_test_124 (
    c_id INT,
    c_num INT,
    c_name VARCHAR(10),
    c_city VARCHAR(10),
    c_add VARCHAR(20)
);
INSERT INTO cur_test_124 VALUES
(1, 18, 'Allen', 'Beijing', 'AAAAABAAAAA'),
(2, 368, 'Bob', 'Shanghai', 'AAAAACAAAAA'),
(3, 59, 'Cathy', 'Shenzhen', 'AAAAADAAAAA'),
(4, 96, 'David', 'Suzhou', 'AAAAAEAAAAA'),
(5, 17, 'Edrwd', 'Fenghuang', 'AAAAAFAAAAA'),
(6, 253, 'Fendi', 'Changsha', 'AAAAAGAAAAA');

-- 创建存储过程，结合update语句，隐式游标属性%NOTFOUND为False，不会影响下一步语句的执行结果；
DROP PROCEDURE IF EXISTS cursor_ftest_124;
CREATE OR REPLACE PROCEDURE cursor_ftest_124()
LANGUAGE plpgsql
AS $$
DECLARE
    fet_city VARCHAR(10) := 'Beijing'; 
BEGIN
    UPDATE cur_test_124 SET c_num = 66 WHERE c_city = fet_city;
    IF NOT FOUND THEN
        DELETE FROM cur_test_124 WHERE c_id = 3;
    END IF;
END;
$$;

CALL cursor_ftest_124();

SELECT * FROM cur_test_124;

DROP TABLE cur_test_124;
DROP PROCEDURE cursor_ftest_124;
