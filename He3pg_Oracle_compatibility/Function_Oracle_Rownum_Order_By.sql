-- @testpoint: rownum�﷨-���order by���ɹ�
-- @owner: fanfada

set compatible_mode to oracle;
show compatible_mode;
drop table if exists test_table;
CREATE TABLE test_table
(
    id       integer       PRIMARY KEY ,
    name     varchar(20)  ,
    age      integer       CHECK(age > 0),
    address  varchar(20)  NOT NULL,
    tele     varchar(20)  DEFAULT '101'
);

INSERT INTO test_table VALUES(1,'charlie', 40, 'shanghai');
INSERT INTO test_table VALUES(2,'lincon', 10, 'xianyang');
INSERT INTO test_table VALUES(3,'charlie', 40, 'chengdu');
INSERT INTO test_table VALUES(4,'lincon', 10, 'xian', '');
INSERT INTO test_table VALUES(5,'charlie', 40, 'chengdu');
INSERT INTO test_table VALUES(6,'lincon', 10, 'xian', '12345657');


SELECT * FROM (SELECT * FROM test_table ORDER BY id) AS sub WHERE ROWNUM < 4;
SELECT * FROM (SELECT * FROM test_table ORDER BY id DESC) AS sub WHERE ROWNUM < 2;
SELECT * FROM (SELECT * FROM test_table ORDER BY id ASC) AS sub WHERE ROWNUM <= 5;

drop table test_table;
set compatible_mode to pg;
