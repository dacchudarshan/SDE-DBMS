CREATE TABLE departmentss
(
    department_id smallint  primary key,
    department_name varchar(50)
)

--constraint pk_dept_id

CREATE TABLE employees(
    emp_id SMALLINT PRIMARY key,
    emp_name VARCHAR(50),
    
    dpt_id SMALLINT CONSTRAINT
    fk_emp_dept_deptid FOREIGN KEY(dpt_id)
    REFERENCES departmentss(department_id)
)

CREATE TABLE projects
(
    project_id SMALLINT,
    project_name VARCHAR(50)
)
alter table projects
alter column project_id smallint NOT NULL


alter table projects 
add CONSTRAINT pk_project_id PRIMARY KEY(project_id)

alter table projects
add emp_id SMALLINT

alter table projects
ADD dept_id SMALLINT

alter table projects
add CONSTRAINT fk_dept_proj_id FOREIGN KEY (dept_id)
REFERENCES departmentss(department_id)

select *from employees

select * from departmentss
select * from employees
select * from projects

INSERT into [departmentss]
--values(1,'R&D')
--values(2,'Development')
--values(3,'Sales & Marketing')

--INSERT into projects
VALUES(2, 'Code System',3)

alter table departmentss
drop column dept_id

delete from departmentss
where department_id = 1

update projects
set dept_id = 1 where project_id = 1

drop table departmentss

alter table employees
ADD dept_name varchar(50)

alter table employees
add CONSTRAINT fk_emp_dep_name
FOREIGN KEY(dept_name)
REFERENCES departmentss(department_name)

ALTER table departmentss
add CONSTRAINT dept_uniq UNIQUE (department_name)
 
CREATE TABLE teachers(
    teacher_id SMALLINT,
    teacher_name VARCHAR(50), 
)

SELECT * from teachers

create CLUSTERED index index_teacherid
on teachers(teacher_id);