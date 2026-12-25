select max(salary) as second_highest
from employees
where salary <(select max(salary)
 from employees);
