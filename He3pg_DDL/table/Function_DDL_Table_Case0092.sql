
-- @testpoint: 列存表的表级PARTIAL CLUSTER KEY约束。
-- @owner: jikang


DROP TABLE IF EXISTS tab_12;
CREATE TABLE tab_12
(id                     numeric(7),
 use_filename              VARCHAR(20),
 filename                  VARCHAR(255),
 text                       VARCHAR(2000));

CREATE INDEX idx_orders_order_date_partial
    ON tab_12 (id)
    WHERE id >= '100' AND id < '10';

-- CLUSTER tab_12 USING idx_orders_order_date_partial;

insert into tab_12 values(1,'李','小龙','截拳道大师');
insert into tab_12 values(2,'zhang','小gou','空手道道大师');
insert into tab_12 values(3,'wan123','xiaoxiao','跆拳道大师');
select * from  tab_12;
drop table if exists tab_12;
