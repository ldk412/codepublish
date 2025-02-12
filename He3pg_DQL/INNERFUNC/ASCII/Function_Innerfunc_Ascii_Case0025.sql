-- @owner: yuchen
-- @testpoint: 与HAVING、ORDER BY联用
drop table if exists zsharding_tbl;
create table zsharding_tbl(C_REAL INT);
select C_REAL,ASCII('=') from zsharding_tbl group by C_REAL,ASCII('=') having ASCII('=')=54 order by C_REAL,ASCII(('='));
drop table if exists zsharding_tbl;