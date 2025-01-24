--  @owner: liangxiaohai
--  @testpoint:结合存储过程，隐式游标，结合insert into语句，属性%ROWCOUNT的使用；

-- 前置条件
DROP TABLE IF EXISTS cur_test_139;
CREATE TABLE cur_test_139 (
    c_id INT,
    c_num INT,
    c_name VARCHAR(10),
    c_city VARCHAR(10),
    c_add VARCHAR(20)
);
INSERT INTO cur_test_139 VALUES
(1, 18, 'Allen', 'Beijing', 'AAAAABAAAAA'),
(2, 368, 'Bob', 'Shanghai', 'AAAAACAAAAA'),
(3, 59, 'Cathy', 'Shenzhen', 'AAAAADAAAAA'),
(4, 96, 'David', 'Suzhou', 'AAAAAEAAAAA'),
(5, 17, 'Edrwd', 'Fenghuang', 'AAAAAFAAAAA'),
(6, 253, 'Fendi', 'Changsha', 'AAAAAGAAAAA');

CREATE TABLE test_139 (
    c_id INT
);

-- 创建存储过程，结合insert into语句，隐式游标属性%ROWCOUNT；
DROP PROCEDURE IF EXISTS cursor_ftest_139;
CREATE OR REPLACE PROCEDURE cursor_ftest_139()
LANGUAGE plpgsql
AS $$
DECLARE
    rowcount INT;
BEGIN
    INSERT INTO test_139 SELECT c_id FROM cur_test_139 WHERE c_num <= 100;
    GET DIAGNOSTICS rowcount = ROW_COUNT; -- 获取受影响的行数
    IF rowcount > 2 THEN
        UPDATE cur_test_139 SET c_add = 'ABCDEFG' WHERE c_id <= 3;
    END IF;
END;
$$;

-- 调用存储过程
CALL cursor_ftest_139();

-- 查询结果
SELECT * FROM test_139;
SELECT * FROM cur_test_139;

-- 清理环境
DROP TABLE cur_test_139;
DROP TABLE test_139;
DROP PROCEDURE cursor_ftest_139;
