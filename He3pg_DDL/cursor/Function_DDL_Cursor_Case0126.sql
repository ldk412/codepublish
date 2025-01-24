--  @owner: liangxiaohai
--  @testpoint:结合存储过程，隐式游标，结合update语句，属性%ROWCOUNT的使用；

-- 前置条件
DROP TABLE IF EXISTS cur_test_126;
CREATE TABLE cur_test_126 (
    c_id INT,
    c_num INT,
    c_name VARCHAR(10),
    c_city VARCHAR(10),
    c_add VARCHAR(20)
);
INSERT INTO cur_test_126 VALUES
(1, 18, 'Allen', 'Beijing', 'AAAAABAAAAA'),
(2, 368, 'Bob', 'Shanghai', 'AAAAACAAAAA'),
(3, 59, 'Cathy', 'Shenzhen', 'AAAAADAAAAA'),
(4, 96, 'David', 'Suzhou', 'AAAAAEAAAAA'),
(5, 17, 'Edrwd', 'Fenghuang', 'AAAAAFAAAAA'),
(6, 253, 'Fendi', 'Changsha', 'AAAAAGAAAAA');

-- 创建存储过程，结合update语句，隐式游标属性%ROWCOUNT；
DROP PROCEDURE IF EXISTS cursor_ftest_126;
CREATE OR REPLACE PROCEDURE cursor_ftest_126()
LANGUAGE plpgsql
AS $$
DECLARE
    fet_num INT := 80;
    rowcount INT;
BEGIN
    UPDATE cur_test_126 SET c_name = 'nnnlllccc' WHERE c_num <= fet_num;
    GET DIAGNOSTICS rowcount = ROW_COUNT; -- 获取受影响的行数
    IF rowcount > 2 THEN
        DELETE FROM cur_test_126 WHERE c_id <= 3;
    END IF;
END;
$$;

-- 调用存储过程
CALL cursor_ftest_126();

-- 查询结果
SELECT * FROM cur_test_126;

-- 清理环境
DROP TABLE cur_test_126;
DROP PROCEDURE cursor_ftest_126;