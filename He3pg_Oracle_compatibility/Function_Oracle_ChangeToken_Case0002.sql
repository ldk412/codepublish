-- @testpoint: ת���ַ�-ƥ����� `%` ���ַ������ɹ�
-- @owner: fanfada

set compatible_mode to oracle;
show compatible_mode;

drop table if exists employees;
CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    manager_id INT,
    department_id INT,
    salary NUMERIC(10, 2)
);

INSERT INTO employees (employee_id, name, manager_id, department_id, salary) VALUES
(1, 'John', NULL, 10, 50000),
(2, 'Jane', 1, 10, 55000),
(3, 'Mike', 1, 10, 52000),
(4, 'Emily', 2, 10, 51000),
(5, 'Robert', 2, 10, 53000),
(6, 'Linda', 3, 10, 54000),
(7, 'Li%nda', 3, 10, 54000),
(8, 'Lin_da', 3, 10, 54000),
(9, '%Lin_da', 3, 10, 54000);


SELECT employee_id, name FROM employees WHERE name LIKE '%\%%' ESCAPE '\';

drop table employees;
set compatible_mode to pg;
