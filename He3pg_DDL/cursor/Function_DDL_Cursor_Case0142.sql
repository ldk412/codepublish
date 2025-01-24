--  @owner: liangxiaohai
--  @testpoint:结合存储过程，隐式游标，结合select语句，属性%FOUND的使用；

-- 前置条件
DROP TABLE IF EXISTS cur_test_142;
CREATE TABLE cur_test_142 (
    c_id INT,
    c_num INT,
    c_name VARCHAR(10),
    c_city VARCHAR(10),
    c_add VARCHAR(20)
);
INSERT INTO cur_test_142 VALUES
(1, 18, 'Allen', 'Beijing', 'AAAAABAAAAA'),
(2, 368, 'Bob', 'Shanghai', 'AAAAACAAAAA'),
(3, 59, 'Cathy', 'Shenzhen', 'AAAAADAAAAA'),
(4, 96, 'David', 'Suzhou', 'AAAAAEAAAAA'),
(5, 17, 'Edrwd', 'Fenghuang', 'AAAAAFAAAAA'),
(6, 253, 'Fendi', 'Changsha', 'AAAAAGAAAAA');

-- 创建存储过程，结合select语句，隐式游标属性%FOUND为True，影响下一步SQL执行结果
DROP PROCEDURE IF EXISTS cursor_ftest_142;
CREATE OR REPLACE PROCEDURE cursor_ftest_142()
LANGUAGE plpgsql
AS $$
DECLARE
    sql_str TEXT;
    rowcount INT;
BEGIN
    sql_str := 'SELECT * FROM cur_test_142 WHERE c_id = 6';
    EXECUTE sql_str;
    GET DIAGNOSTICS rowcount = ROW_COUNT; -- 获取查询返回的行数
    IF rowcount > 0 THEN
        UPDATE cur_test_142 SET c_name = 'CHINA' WHERE c_id <= 3;
    END IF;
END;
$$;

-- 调用存储过程
CALL cursor_ftest_142();

-- 查询结果
SELECT * FROM cur_test_142;

-- 清理环境
DROP TABLE cur_test_142;
DROP PROCEDURE cursor_ftest_142;
