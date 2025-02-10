-- @owner: fanfada
-- @testpoint: 插入正常值，超出字节长度设定，合理报错
DO $$
    DECLARE
        V_C text := '';
    BEGIN
        DROP TABLE IF EXISTS test_char_05;
        CREATE TABLE test_char_05 (stringv char(800));
        FOR I IN 1 .. 801 LOOP
                V_C := V_C || 'x';
            END LOOP;
        INSERT INTO test_char_05 (stringv) VALUES (V_C);
    END $$;
/

drop table test_char_05;
