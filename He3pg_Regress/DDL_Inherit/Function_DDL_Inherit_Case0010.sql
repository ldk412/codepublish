-- @testpoint: Regress, Function, DDL_Inherit
-- @owner: lijing3 
--10：验证继承表的约束和继承行为（多继承）
DROP TABLE if exists firstparent, secondparent, jointchild, thirdparent, otherchild;
CREATE TABLE firstparent (tomorrow date default now()::date + 1);
CREATE TABLE secondparent (tomorrow date default  now() :: date  +  1);
CREATE TABLE jointchild () INHERITS (firstparent, secondparent);  -- ok
CREATE TABLE thirdparent (tomorrow date default now()::date - 1);
--CREATE TABLE otherchild () INHERITS (firstparent, thirdparent);  -- not ok,预期失败
CREATE TABLE otherchild (tomorrow date default now())
  INHERITS (firstparent, thirdparent);  -- ok, child resolves ambiguous default

DROP TABLE firstparent, secondparent, jointchild, thirdparent, otherchild;