--  @owner: liangxiaohai
--  @testpoint:结合存储过程，显式游标，属性%ROWCOUNT的使用,返回已从游标中读取的记录数；

-- 前置条件
DROP TABLE IF EXISTS cur_test_120;
CREATE TABLE cur_test_120 (
    c_id INT,
    c_num INT,
    c_name VARCHAR(10),
    c_city VARCHAR(10),
    c_add VARCHAR(20)
);
INSERT INTO cur_test_120 VALUES
(1, 18, 'Allen', 'Beijing', 'AAAAABAAAAA'),
(2, 368, 'Bob', 'Shanghai', 'AAAAACAAAAA'),
(3, 59, 'Cathy', 'Shenzhen', 'AAAAADAAAAA'),
(4, 96, 'David', 'Suzhou', 'AAAAAEAAAAA'),
(5, 17, 'Edrwd', 'Fenghuang', 'AAAAAFAAAAA'),
(6, 253, 'Fendi', 'Changsha', 'AAAAAGAAAAA');

-- 创建存储过程，显式游标属性%rowcount的使用；
DROP PROCEDURE IF EXISTS cursor_ftest_120;
CREATE OR REPLACE PROCEDURE cursor_ftest_120()
LANGUAGE plpgsql
AS $$
DECLARE
    fet_city VARCHAR(10);
    row_count INT := 0; -- 手动维护一个计数器
    c120 CURSOR FOR SELECT c_city FROM cur_test_120 WHERE c_id <= 5;
BEGIN
    OPEN c120;
    LOOP
        FETCH c120 INTO fet_city;
        EXIT WHEN NOT FOUND; -- 检查是否已读取完所有数据
        row_count := row_count + 1; -- 每次成功提取一行，计数器加1
        RAISE INFO 'fetch results: %', fet_city;
        RAISE INFO 'rowcount: %', row_count; -- 打印当前已读取的行数
    END LOOP;
    CLOSE c120;
END;
$$;

-- 调用存储过程
CALL cursor_ftest_120();

-- 清理环境
DROP TABLE cur_test_120;
DROP PROCEDURE cursor_ftest_120;
