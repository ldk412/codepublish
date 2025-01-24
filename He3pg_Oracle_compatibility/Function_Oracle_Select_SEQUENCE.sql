-- @testpoint: ��ѯ����ֵ���ɹ�
-- @owner: fanfada

set compatible_mode to oracle;
show compatible_mode;

drop sequence if exists test_oracle_seq cascade;
CREATE SEQUENCE test_oracle_seq CACHE 10 MINVALUE 7 MAXVALUE 7777 CYCLE;

SELECT nextval('test_oracle_seq');
SELECT currval('test_oracle_seq');

  

select test_oracle_seq.nextval;

select test_oracle_seq.currval;

SELECT * FROM pg_sequences WHERE schemaname = 'public' AND sequencename = 'test_oracle_seq ';
 
\d test_oracle_seq
ALTER SEQUENCE test_oracle_seq NOCACHE;

\d test_oracle_seq
ALTER SEQUENCE test_oracle_seq NOCYCLE;

\d test_oracle_seq
ALTER SEQUENCE test_oracle_seq NOMINVALUE;

\d test_oracle_seq
ALTER SEQUENCE test_oracle_seq NOMAXVALUE;

\d test_oracle_seq
DROP SEQUENCE test_oracle_seq;
set compatible_mode to pg;
