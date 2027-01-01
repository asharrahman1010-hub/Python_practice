use sql_hr;

DELIMITER //

DROP PROCEDURE IF EXISTS get_employee_by_salary//

CREATE PROCEDURE get_employee_by_salary(IN p_salary INT)
BEGIN
    SELECT name, salary
    FROM sql_hr.emp_info
    WHERE salary = p_salary;
END//

DELIMITER ;

call get_employee_by_salary(20000);

