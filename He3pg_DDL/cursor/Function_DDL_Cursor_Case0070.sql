--  @owner: liangxiaohai
-- @testpoint: declare声明静态游标，指定参数和类型，for指定query；

--前置条件

DROP TABLE IF EXISTS cur_test_70;
CREATE TABLE cur_test_70 (
    c_id INT,
    c_num INT,
    c_name VARCHAR(10),
    c_city VARCHAR(10),
    c_add VARCHAR(20)
);

INSERT INTO cur_test_70 VALUES
(1, 18, 'Allen', 'Beijing', 'AAAAABAAAAA'),
(2, 368, 'Bob', 'Shanghai', 'AAAAACAAAAA'),
(3, 59, 'Cathy', 'Shenzhen', 'AAAAADAAAAA'),
(4, 96, 'David', 'Suzhou', 'AAAAAEAAAAA'),
(5, 17, 'Edrwd', 'Fenghuang', 'AAAAAFAAAAA'),
(6, 253, 'Fendi', 'Changsha', 'AAAAAGAAAAA');

-- 创建存储过程
DROP PROCEDURE IF EXISTS cursor_ftest_70;
CREATE OR REPLACE PROCEDURE cursor_ftest_70(IN p_c_id INT)
AS $$
DECLARE
    c70 REFCURSOR;  
    sql_str TEXT;   
BEGIN
    sql_str := 'SELECT c_name FROM cur_test_70 WHERE c_id = ' || p_c_id;

    OPEN c70 FOR EXECUTE sql_str;
    
    CLOSE c70;
END;
$$ LANGUAGE plpgsql;


DROP TABLE cur_test_70;
DROP PROCEDURE cursor_ftest_70;

