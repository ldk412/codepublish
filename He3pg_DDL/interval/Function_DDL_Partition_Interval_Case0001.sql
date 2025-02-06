--@owner:huangwei
-- @testpoint: 对分区表名长度超过63进行截取


drop table if exists pppppppppppppplpppppppppppppplpppppppppppppplpppppppppppppplppp;
create table pppppppppppppplpppppppppppppplpppppppppppppplpppppppppppppplppppppppppppppl(
col_1 smallint,
col_2 char(30),
col_3 int,
col_4 date not null,
col_5 boolean,
col_6 nchar(30),
col_7 float
)
partition by range (col_4);
CREATE TABLE partition_table_001_p1 PARTITION OF pppppppppppppplpppppppppppppplpppppppppppppplpppppppppppppplppppppppppppppl FOR VALUES FROM ('2025-01-01') TO ('2025-02-28');

-- 查询分区信息
SELECT c.relname AS partition_name
FROM pg_inherits i
         JOIN pg_class c ON i.inhrelid = c.oid
         JOIN pg_class p ON i.inhparent = p.oid
WHERE p.relname = 'pppppppppppppplpppppppppppppplpppppppppppppplpppppppppppppplppppppppppppppl';

drop table pppppppppppppplpppppppppppppplpppppppppppppplpppppppppppppplppp;