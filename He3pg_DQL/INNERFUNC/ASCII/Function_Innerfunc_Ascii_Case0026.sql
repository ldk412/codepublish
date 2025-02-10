-- @owner: yuchen
-- @testpoint: 与GROUP BY联用
drop table if exists zsharding_tbl;
create table zsharding_tbl(C_REAL int);
select C_REAL,ASCII(('=')) from zsharding_tbl group by C_REAL,ASCII(('=')) order by C_REAL,ASCII(('='));
drop table if exists zsharding_tbl;