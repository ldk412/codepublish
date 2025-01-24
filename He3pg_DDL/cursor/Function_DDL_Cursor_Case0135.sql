--  @owner: liangxiaohai
--  @testpoint:结合存储过程，隐式游标，结合insert into语句，属性%FOUND的使用；

-- 前置条件
DROP TABLE IF EXISTS cur_test_135;
CREATE TABLE cur_test_135 (
    c_id INT,
    c_num INT,
    c_name VARCHAR(10),
    c_city VARCHAR(10),
    c_add VARCHAR(20)
);
INSERT INTO cur_test_135 VALUES
(1, 18, 'Allen', 'Beijing', 'AAAAABAAAAA'),
(2, 368, 'Bob', 'Shanghai', 'AAAAACAAAAA'),
(3, 59, 'Cathy', 'Shenzhen', 'AAAAADAAAAA'),
(4, 96, 'David', 'Suzhou', 'AAAAAEAAAAA'),
(5, 17, 'Edrwd', 'Fenghuang', 'AAAAAFAAAAA'),
(6, 253, 'Fendi', 'Changsha', 'AAAAAGAAAAA');

CREATE TABLE test_135 (
    id INT
);

-- 创建存储过程，结合insert into语句，隐式游标属性%FOUND为False,不会影响下一步SQL执行结果；
DROP PROCEDURE IF EXISTS cursor_ftest_135;
CREATE OR REPLACE PROCEDURE cursor_ftest_135()
LANGUAGE plpgsql
AS $$
BEGIN
    INSERT INTO test_135 SELECT c_id FROM cur_test_135 WHERE c_num = 100;
    IF FOUND THEN
        DELETE FROM cur_test_135 WHERE c_id <= 3;
    END IF;
END;
$$;

-- 调用存储过程
CALL cursor_ftest_135();

-- 查询结果
SELECT * FROM cur_test_135;

-- 清理环境
DROP TABLE cur_test_135;
DROP PROCEDURE cursor_ftest_135;
DROP TABLE test_135;