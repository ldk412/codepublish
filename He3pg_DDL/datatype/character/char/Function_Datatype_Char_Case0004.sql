-- @owner: opentestcase035
-- @date: 2020-6-6
-- @testpoint: 插入正常值，字节长度设为合理范围
-- @modifier: opentestcase001
-- @modify at: 2020-11-05


DO $$
    DECLARE
        V_C VARCHAR(800) := '';
    BEGIN
        DROP TABLE IF EXISTS test_char_04;
        CREATE TABLE test_char_04 (stringv CHAR(800));

        FOR I IN 1 .. 800 LOOP
                V_C := V_C || 'x';
            END LOOP;
        INSERT INTO test_char_04 (stringv) VALUES (V_C);
    END $$;
/
select * from test_char_04;
drop table test_char_04;