--  @owner: liangxiaohai
--  @testpoint:结合存储过程，隐式游标，结合select语句，属性%ROWCOUNT的使用；

-- 前置条件
DROP TABLE IF EXISTS cur_test_147;
CREATE TABLE cur_test_147 (
    c_id INT,
    c_num INT,
    c_name VARCHAR(10),
    c_city VARCHAR(10),
    c_add VARCHAR(20)
);

INSERT INTO cur_test_147 VALUES
(1, 18, 'Allen', 'Beijing', 'AAAAABAAAAA'),
(2, 368, 'Bob', 'Shanghai', 'AAAAACAAAAA'),
(3, 59, 'Cathy', 'Shenzhen', 'AAAAADAAAAA'),
(4, 96, 'David', 'Suzhou', 'AAAAAEAAAAA'),
(5, 17, 'Edrwd', 'Fenghuang', 'AAAAAFAAAAA'),
(6, 253, 'Fendi', 'Changsha', 'AAAAAGAAAAA');

-- 创建存储过程，结合select语句，隐式游标属性%ROWCOUNT；
DROP PROCEDURE IF EXISTS cursor_ftest_147;
CREATE OR REPLACE PROCEDURE cursor_ftest_147()
AS $$
DECLARE
    row_count INT;
BEGIN
    -- 执行查询并获取返回的行数
    EXECUTE 'SELECT COUNT(*) FROM cur_test_147 WHERE c_id < 5' INTO row_count;

    -- 根据行数判断是否执行删除操作
    IF row_count > 3 THEN
        DELETE FROM cur_test_147 WHERE c_id <= 3;
    END IF;
END;
$$ LANGUAGE plpgsql;

-- 调用存储过程
CALL cursor_ftest_147();

-- 查询结果
SELECT * FROM cur_test_147;

-- 清理环境
DROP TABLE cur_test_147;
DROP PROCEDURE cursor_ftest_147;
