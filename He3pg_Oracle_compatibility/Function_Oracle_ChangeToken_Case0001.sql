-- @testpoint: ת���ַ�-ƥ��ͬʱ���� `%` �� `_` ���ַ������ɹ�
-- @owner: fanfada

set compatible_mode to oracle;
show compatible_mode;

drop table if exists employees;
create table employees
(
    employee_id   SERIAL primary key,
    first_name    VARCHAR(255) not null,
    last_name     VARCHAR(255) not null,
    manager_id    INT,
    department_id INT,
    salary        NUMERIC(10, 2)
);

INSERT INTO employees (employee_id, first_name, last_name, manager_id, department_id, salary) VALUES
(1, 'John', 'Doe', NULL, 10, 50000),
(2, 'Jane', 'Smith', 1, 10, 55000),
(3, 'Mike', 'Brown', 1, 10, 52000),
(4, 'Emily', 'White', 2, 10, 51000),
(5, 'Robert', 'Green', 2, 10, 53000),
(6, 'Linda', 'Black', 3, 10, 54000),
(7, 'Li%nda', 'Black', 3, 10, 54000),
(8, 'Lin_da', 'Black', 3, 10, 54000),
(9, '%Lin_da', 'Black', 3, 10, 54000);

select * from employees where first_name  LIKE '%\%%\_%' ESCAPE '\';

drop table employees;
set compatible_mode to pg;
