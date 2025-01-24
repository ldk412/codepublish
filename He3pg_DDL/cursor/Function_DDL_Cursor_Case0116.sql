--  @owner: liangxiaohai
--  @testpoint:结合存储过程，显式游标，属性%FOUND的使用；

-- 前置条件
DROP TABLE IF EXISTS cur_test_116;
CREATE TABLE cur_test_116 (
    c_id INT,
    c_num INT,
    c_name VARCHAR(10),
    c_city VARCHAR(10),
    c_add VARCHAR(20)
);
INSERT INTO cur_test_116 VALUES
(1, 18, 'Allen', 'Beijing', 'AAAAABAAAAA'),
(2, 368, 'Bob', 'Shanghai', 'AAAAACAAAAA'),
(3, 59, 'Cathy', 'Shenzhen', 'AAAAADAAAAA'),
(4, 96, 'David', 'Suzhou', 'AAAAAEAAAAA'),
(5, 17, 'Edrwd', 'Fenghuang', 'AAAAAFAAAAA'),
(6, 253, 'Fendi', 'Changsha', 'AAAAAGAAAAA');

-- 创建存储过程，显式游标属性%FOUND的使用；
DROP PROCEDURE IF EXISTS cursor_ftest_116;
CREATE OR REPLACE PROCEDURE cursor_ftest_116()
LANGUAGE plpgsql
AS $$
DECLARE
    fet_city VARCHAR(10);
    c116 CURSOR FOR SELECT c_city FROM cur_test_116 WHERE c_id <= 5;
BEGIN
    OPEN c116;
    LOOP
        FETCH c116 INTO fet_city;
        EXIT WHEN NOT FOUND; -- 使用 NOT FOUND 检查是否还有数据
        RAISE INFO 'fetch results: %', fet_city;
    END LOOP;
    CLOSE c116;
END;
$$;

-- 调用存储过程
CALL cursor_ftest_116();

-- 清理环境
DROP TABLE cur_test_116;
DROP PROCEDURE cursor_ftest_116;