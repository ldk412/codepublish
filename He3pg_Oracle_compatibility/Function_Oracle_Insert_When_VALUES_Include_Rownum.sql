-- @testpoint: insert when VALUES include rownum��������
-- @owner: fanfada

set compatible_mode to oracle;
show compatible_mode;

drop table if exists distributors;
CREATE TABLE distributors (id int, name varchar(20));

--insert data
INSERT INTO distributors VALUES (1, 'westward');
INSERT INTO distributors VALUES (1, 'walt disney');
INSERT INTO distributors VALUES (1, 'warner bros');
INSERT INTO distributors VALUES (1, 'warren beatty');

INSERT INTO distributors VALUES (rownum, 'qwer');
INSERT INTO distributors(id, name) VALUES (2, 'abcd'), (rownum+1, 'qwer');

drop table distributors;
set compatible_mode to pg;
