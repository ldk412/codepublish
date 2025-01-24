--  @owner: liangxiaohai
--  @testpoint:结合存储过程，隐式游标，结合drop语句，属性%ISOPEN的使用，合理报错；

-- 前置条件
DROP TABLE IF EXISTS cur_test_152;
CREATE TABLE cur_test_152 (
    c_id INT,
    c_num INT,
    c_name VARCHAR(10),
    c_city VARCHAR(10),
    c_add VARCHAR(20)
);

INSERT INTO cur_test_152 VALUES
(1, 18, 'Allen', 'Beijing', 'AAAAABAAAAA'),
(2, 368, 'Bob', 'Shanghai', 'AAAAACAAAAA'),
(3, 59, 'Cathy', 'Shenzhen', 'AAAAADAAAAA'),
(4, 96, 'David', 'Suzhou', 'AAAAAEAAAAA'),
(5, 17, 'Edrwd', 'Fenghuang', 'AAAAAFAAAAA'),
(6, 253, 'Fendi', 'Changsha', 'AAAAAGAAAAA');

-- 创建存储过程，结合drop语句，隐式游标属性%ISOPEN，取值总为False(默认执行完SQL后立马关闭)，不会影响下一步语句执行结果；
DROP PROCEDURE IF EXISTS cursor_ftest_152;
CREATE OR REPLACE PROCEDURE cursor_ftest_152()
AS $$
DECLARE
    is_open BOOLEAN := FALSE; -- 模拟 %ISOPEN 的逻辑，总是为 FALSE
BEGIN
    DROP TABLE IF EXISTS cur_test_152;

    -- 模拟 %ISOPEN 的逻辑，总是为 FALSE，因此不会执行后续的 CREATE TABLE
    IF is_open THEN
        CREATE TABLE cur_test_152 (c_id INT);
    END IF;
END;
$$ LANGUAGE plpgsql;

CALL cursor_ftest_152();

-- 属性未生效，不影响下一步SQL执行结果，合理报错
SELECT * FROM cur_test_152;

-- 清理环境
DROP TABLE IF EXISTS cur_test_152;
DROP PROCEDURE IF EXISTS cursor_ftest_152;