-- @testpoint: �������޸�sequence���ɹ�
-- @owner: fanfada

set compatible_mode to oracle;
show compatible_mode;

drop sequence if exists test_oracle_seq cascade;

CREATE SEQUENCE test_oracle_seq START 10 NOCACHE NOMINVALUE NOMAXVALUE NOCYCLE;

SELECT nextval('test_oracle_seq');
SELECT currval('test_oracle_seq');

select test_oracle_seq.nextval;

select test_oracle_seq.currval;

--\d test_oracle_seq;
ALTER SEQUENCE test_oracle_seq CACHE 3;

--\d test_oracle_seq;
ALTER SEQUENCE test_oracle_seq CYCLE;

--\d test_oracle_seq;
ALTER SEQUENCE test_oracle_seq MINVALUE 2;

--\d test_oracle_seq;
ALTER SEQUENCE test_oracle_seq MAXVALUE 9999;

--\d test_oracle_seq;
DROP SEQUENCE test_oracle_seq;

SELECT * FROM pg_sequences WHERE schemaname = 'public' AND sequencename = 'test_oracle_seq ';
set compatible_mode to pg;
