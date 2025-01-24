--  @owner: liangxiaohai
--  @testpoint:结合存储过程，隐式游标，结合drop语句，属性%NOTFOUND的使用，合理报错；

-- 前置条件
DROP TABLE IF EXISTS cur_test_141;
CREATE TABLE cur_test_141 (
    c_id INT,
    c_num INT,
    c_name VARCHAR(10),
    c_city VARCHAR(10),
    c_add VARCHAR(20)
);
INSERT INTO cur_test_141 VALUES
(1, 18, 'Allen', 'Beijing', 'AAAAABAAAAA'),
(2, 368, 'Bob', 'Shanghai', 'AAAAACAAAAA'),
(3, 59, 'Cathy', 'Shenzhen', 'AAAAADAAAAA'),
(4, 96, 'David', 'Suzhou', 'AAAAAEAAAAA'),
(5, 17, 'Edrwd', 'Fenghuang', 'AAAAAFAAAAA'),
(6, 253, 'Fendi', 'Changsha', 'AAAAAGAAAAA');

-- 创建存储过程，结合drop语句，隐式游标属性%NOTFOUND，没有读记录返回，属性未生效
DROP PROCEDURE IF EXISTS cursor_ftest_141;
CREATE OR REPLACE PROCEDURE cursor_ftest_141()
LANGUAGE plpgsql
AS $$
BEGIN
    DROP TABLE cur_test_141;
    -- %NOTFOUND 对 DDL 操作无效，因此不会生效
    IF NOT FOUND THEN
        CREATE TABLE cur_test_140 (c_id INT);
    END IF;
END;
$$;

-- 调用存储过程
CALL cursor_ftest_141();

-- 属性未生效，不影响下一步 SQL 执行结果，合理报错
SELECT * FROM cur_test_141;

-- 清理环境
DROP PROCEDURE cursor_ftest_141;
