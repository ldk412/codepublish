--  @owner: liangxiaohai
-- @testpoint: 结合存储过程，隐式游标，游标名不为SQL，合理报错；


-- 前置条件
DROP TABLE IF EXISTS cur_test_127;
CREATE TABLE cur_test_127 (
    c_id INT,
    c_num INT,
    c_name VARCHAR(10),
    c_city VARCHAR(10),
    c_add VARCHAR(20)
);
INSERT INTO cur_test_127 VALUES
(1, 18, 'Allen', 'Beijing', 'AAAAABAAAAA'),
(2, 368, 'Bob', 'Shanghai', 'AAAAACAAAAA'),
(3, 59, 'Cathy', 'Shenzhen', 'AAAAADAAAAA'),
(4, 96, 'David', 'Suzhou', 'AAAAAEAAAAA'),
(5, 17, 'Edrwd', 'Fenghuang', 'AAAAAFAAAAA'),
(6, 253, 'Fendi', 'Changsha', 'AAAAAGAAAAA');

-- 创建存储过程，隐式游标，游标名不为SQL；
DROP PROCEDURE IF EXISTS cursor_ftest_127;
CREATE OR REPLACE PROCEDURE cursor_ftest_127()
LANGUAGE plpgsql
AS $$
DECLARE
    fet_num INT := 80;
BEGIN
    UPDATE cur_test_127 SET c_name = 'test' WHERE c_num <= fet_num;
    -- 故意使用不存在的游标名，触发报错
    IF test%rowcount > 2 THEN
        DELETE FROM cur_test_127 WHERE c_id <= 3;
    END IF;
END;
$$;

-- 调用存储过程
CALL cursor_ftest_127();

-- 清理环境
DROP TABLE cur_test_127;
DROP PROCEDURE cursor_ftest_127;

