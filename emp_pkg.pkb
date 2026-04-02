------------------------History to be added - version1.2
CREATE OR REPLACE PACKAGE BODY emp_pkg AS

  PROCEDURE add_employee (
    p_emp_id    IN NUMBER,
    p_emp_name  IN VARCHAR2,
    p_salary    IN NUMBER
  ) IS
  BEGIN
    INSERT INTO emp (
      emp_id,
      emp_name,
      salary
    )
    VALUES (
      p_emp_id,
      p_emp_name,
      p_salary
    );

    COMMIT;
  END add_employee;

  FUNCTION get_salary (
    p_emp_id IN NUMBER
  ) RETURN NUMBER IS
    v_salary emp.salary%TYPE;
  BEGIN
    SELECT salary
    INTO v_salary
    FROM emp
    WHERE emp_id = p_emp_id;

    RETURN v_salary;
  EXCEPTION
    WHEN NO_DATA_FOUND THEN
      RETURN NULL;
  END get_salary;

END emp_pkg;
/