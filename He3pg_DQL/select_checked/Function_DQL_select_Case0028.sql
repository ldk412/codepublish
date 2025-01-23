
-- @testpoint: DQL语法，结合sum...over
-- @owner: yuchen

drop table if exists select_test_tab;
create table select_test_tab(id numeric,name varchar(30),age numeric);

--expect:成功
insert into select_test_tab values(1,'aaa',10);
insert into select_test_tab values(2,'bbb',12);
insert into select_test_tab values(3,'ccc',14);
insert into select_test_tab values(4,'ddd',16);
insert into select_test_tab values(1,'eee',18);
insert into select_test_tab values(1,'adc',20);
insert into select_test_tab values(1,'abc',21);
insert into select_test_tab values(2,'eea',22);
insert into select_test_tab values(2,'eae',24);
insert into select_test_tab values(3,'ede',26);
insert into select_test_tab values(3,'aee',28);
insert into select_test_tab values(4,'cee',25);
insert into select_test_tab values(4,'gee',22);
insert into select_test_tab values(5,'fee',21);
insert into select_test_tab values(5,'iee',28);

--expect:成功
select id,name,age,sum(age) over (partition by id order by name),sum(age) over (partition by id),sum(age) over () from select_test_tab order by 1;

drop table select_test_tab;
