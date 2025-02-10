-- @owner: opentestcase035
-- @date: 2020-6-6
-- @testpoint: 插入截取函数及拼接英文字符串结合测试
-- @modifier: opentestcase001
-- @modify at: 2020-11-05

DO $$
    DECLARE
        V_C VARCHAR(800) := '';
    BEGIN
        DROP TABLE IF EXISTS test_char_07;
        CREATE TABLE test_char_07 (name CHAR(800));

        FOR I IN 1 .. 800 LOOP
                V_C := V_C || 'x';
            END LOOP;
        INSERT INTO test_char_07 (name) VALUES (V_C);
    END $$;
/
insert into test_char_07 select substr(name,1,799)||'x' from  test_char_07;
drop table test_char_07;