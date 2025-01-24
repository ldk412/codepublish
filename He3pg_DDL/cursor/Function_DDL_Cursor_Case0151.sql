--  @owner: liangxiaohai
--  @testpoint:结合存储过程，隐式游标，结合create语句，属性%ROWCOUNT的使用；

-- 前置条件
DROP TABLE IF EXISTS cur_test_151;
CREATE TABLE cur_test_151 (
    c_id INT,
    c_num INT,
    c_name VARCHAR(10),
    c_city VARCHAR(10),
    c_add VARCHAR(20)
);

INSERT INTO cur_test_151 VALUES
(1, 18, 'Allen', 'Beijing', 'AAAAABAAAAA'),
(2, 368, 'Bob', 'Shanghai', 'AAAAACAAAAA');

-- 创建存储过程，结合create语句，隐式游标属性%ROWCOUNT；
DROP PROCEDURE IF EXISTS cursor_ftest_151;
CREATE OR REPLACE PROCEDURE cursor_ftest_151()
AS $$
DECLARE
    row_count INT;
BEGIN
    CREATE TABLE test_151 (id INT);
    GET DIAGNOSTICS row_count = ROW_COUNT;

    IF row_count = 1 THEN
        DELETE FROM cur_test_151 WHERE c_id <= 3;
    END IF;
END;
$$ LANGUAGE plpgsql;

CALL cursor_ftest_151();

-- 属性未生效，没有返回读到的记录数，不影响下一步SQL执行结果
SELECT * FROM cur_test_151;

-- 清理环境
DROP TABLE IF EXISTS cur_test_151;
DROP TABLE IF EXISTS test_151;
DROP PROCEDURE IF EXISTS cursor_ftest_151;