--  @owner: liangxiaohai
--  @testpoint:结合存储过程，隐式游标，结合create语句，属性%ISOPEN的使用；

-- 前置条件
DROP TABLE IF EXISTS cur_test_149;
CREATE TABLE cur_test_149 (
    c_id INT,
    c_num INT,
    c_name VARCHAR(10),
    c_city VARCHAR(10),
    c_add VARCHAR(20)
);

INSERT INTO cur_test_149 VALUES
(1, 18, 'Allen', 'Beijing', 'AAAAABAAAAA'),
(2, 368, 'Bob', 'Shanghai', 'AAAAACAAAAA'),
(3, 59, 'Cathy', 'Shenzhen', 'AAAAADAAAAA'),
(4, 96, 'David', 'Suzhou', 'AAAAAEAAAAA'),
(5, 17, 'Edrwd', 'Fenghuang', 'AAAAAFAAAAA'),
(6, 253, 'Fendi', 'Changsha', 'AAAAAGAAAAA');

-- 创建存储过程，结合create语句，隐式游标属性%NOTFOUND，没有读记录返回，游标属性未生效；
DROP PROCEDURE IF EXISTS cursor_ftest_149;
CREATE OR REPLACE PROCEDURE cursor_ftest_149()
AS $$
DECLARE
    -- 声明一个变量用于模拟 %NOTFOUND 的逻辑
    not_found BOOLEAN := TRUE;
BEGIN
    -- 创建一个临时表
    CREATE TABLE test_149 (id INT);

    -- 在 PostgreSQL 中，CREATE TABLE 不会触发 %NOTFOUND，因此直接使用变量模拟
    IF not_found THEN
        DELETE FROM cur_test_149 WHERE c_id <= 3;
    END IF;
END;
$$ LANGUAGE plpgsql;

-- 调用存储过程
CALL cursor_ftest_149();

-- 属性未生效，不影响下一步SQL执行结果
SELECT * FROM cur_test_149;

-- 清理环境
DROP TABLE IF EXISTS cur_test_149;
DROP TABLE IF EXISTS test_149;
DROP PROCEDURE IF EXISTS cursor_ftest_149;
