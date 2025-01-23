-- @testpoint: 存储过程使用游标
-- @owner: fanfada

--step1:建表;expect:成功
DROP TABLE IF EXISTS T_ABORT_057;
CREATE TABLE T_ABORT_057(id INT, num NUMERIC, ctime DATE);

-- 创建存储过程，使用游标
CREATE OR REPLACE PROCEDURE PROC_ABORT_057(str BOOLEAN)
    LANGUAGE plpgsql AS
$$
DECLARE
    cursor1 REFCURSOR;  -- 游标变量
    i INT;
BEGIN
    -- 循环插入数据
    FOR i IN 1..5 LOOP
            -- 插入数据，并使用 INTERVAL 来模拟 add_months 函数
            INSERT INTO T_ABORT_057 VALUES(i, 12.5 + i, '2018-10-12'::DATE + (i * INTERVAL '1 month'));

            -- 根据条件提交或回滚事务
            IF i % 2 = 0 THEN
                COMMIT;  -- 提交事务
            ELSE
                ROLLBACK;  -- 回滚事务
            END IF;
        END LOOP;

    -- 打开游标，查询插入的数据并排序
    OPEN cursor1 FOR SELECT * FROM T_ABORT_057 ORDER BY id, num;

    -- 返回游标（根据实际需要，可选择是否返回游标的结果）
    -- 例如，如果需要返回游标的结果，可以使用 FETCH。
END;
$$;
/
CALL PROC_ABORT_057(true);
SELECT * FROM T_ABORT_057;

--step3:环境清理;expect:成功
DROP PROCEDURE PROC_ABORT_057(boolean);
DROP TABLE T_ABORT_057;
