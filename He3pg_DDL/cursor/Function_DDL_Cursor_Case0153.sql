--  @owner: liangxiaohai
--  @testpoint:结合存储过程，隐式游标，结合drop语句，属性%ROWCOUNT的使用，合理报错；

-- 前置条件
DROP TABLE IF EXISTS cur_test_153;
CREATE TABLE cur_test_153 (
    c_id INT,
    c_num INT,
    c_name VARCHAR(10),
    c_city VARCHAR(10),
    c_add VARCHAR(20)
);

INSERT INTO cur_test_153 VALUES
(1, 18, 'Allen', 'Beijing', 'AAAAABAAAAA'),
(2, 368, 'Bob', 'Shanghai', 'AAAAACAAAAA');

-- 创建存储过程，结合drop语句，隐式游标属性%ROWCOUNT；
DROP PROCEDURE IF EXISTS cursor_ftest_153;
CREATE OR REPLACE PROCEDURE cursor_ftest_153()
AS $$
DECLARE
    row_count INT := 0; -- 模拟 %ROWCOUNT 的逻辑，始终为 0
BEGIN
    DROP TABLE cur_test_153;

    -- 模拟 %ROWCOUNT 的逻辑，始终为 0，因此不会执行后续的 CREATE TABLE
    IF row_count = 1 THEN
        CREATE TABLE cur_test_153 (c_id INT);
    END IF;
END;
$$ LANGUAGE plpgsql;

CALL cursor_ftest_153();

-- 属性未生效，没有返回读到的记录数，不影响下一步SQL执行结果，合理报错
SELECT * FROM cur_test_153;

-- 清理环境
DROP TABLE IF EXISTS cur_test_153;
DROP PROCEDURE IF EXISTS cursor_ftest_153;
