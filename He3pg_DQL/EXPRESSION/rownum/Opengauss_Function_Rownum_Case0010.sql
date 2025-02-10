-- @owner: yuchen
-- @testpoint: 检查rownum的执行计划是否最优 合理报错

drop table if exists teacher;
create table teacher
(
    id int PRIMARY key,
    name varchar(10) not null
);
CREATE OR REPLACE PROCEDURE insert_employees()
    LANGUAGE plpgsql
AS $$
DECLARE
    i INTEGER;  -- 用于遍历数字范围
BEGIN
    -- 使用 FOR 循环插入 10 条数据
    FOR i IN 1..10 LOOP
            -- 插入数据，每次迭代插入一条记录
            INSERT INTO teacher (id, name)
            VALUES (i, 'Employee ');  -- 假设工资从 5000 开始，每次增加 100
        END LOOP;

    -- 提交事务
    COMMIT;
END;
$$;
-- /
call insert_employees();
EXPLAIN analyse select * from teacher;
EXPLAIN analyse select * from teacher where rownum < 10;
drop procedure if exists insert_data;
--清理环境
drop table if exists teacher;