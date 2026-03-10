--P02A
--c0943138
--Questions 1 to 14


--1 

BEGIN
    INSERT INTO C2_STUDENTS (student_id, first_name, last_name, enrollment_date, program, gpa)
    VALUES (11, 'Kim', 'Green', DATE '2023-10-20', 'Computer Science', 3.5);

    DBMS_OUTPUT.PUT_LINE('Rows inserted: ' || SQL%ROWCOUNT);
END;


--2 

BEGIN
    UPDATE C2_STUDENTS
    SET gpa = 3.9
    WHERE student_id = 3;

    DBMS_OUTPUT.PUT_LINE('Rows updated: ' || SQL%ROWCOUNT);
END;

--3 

BEGIN
    DELETE FROM C2_STUDENTS
    WHERE student_id = 9;

    DBMS_OUTPUT.PUT_LINE('Rows deleted: ' || SQL%ROWCOUNT);
END;


--4 

BEGIN
  FOR r IN (
    SELECT first_name, last_name
    FROM C2_STUDENTS
    WHERE student_id = 4
  ) LOOP
    DBMS_OUTPUT.PUT_LINE('Name: ' || r.first_name || ' ' || r.last_name);
    
    DBMS_OUTPUT.PUT_LINE('Rows fetched: 1');
  END LOOP;
END;


--5 

DECLARE
    v_avg_gpa NUMBER(4,2);
  BEGIN
    SELECT AVG(gpa)
    INTO v_avg_gpa
    FROM C2_STUDENTS;
    DBMS_OUTPUT.PUT_LINE('Average GPA: ' || TO_CHAR(v_avg_gpa, '0.00'));
    
    DBMS_OUTPUT.PUT_LINE('Rows processed: 1');
END;

--6 

DECLARE
  v_student C2_STUDENTS%ROWTYPE;
BEGIN
  SELECT *
  INTO v_student
  FROM C2_STUDENTS
  WHERE student_id = 2;

  DBMS_OUTPUT.PUT_LINE('Name: ' || v_student.first_name || ' ' || v_student.last_name);
  DBMS_OUTPUT.PUT_LINE('Program: ' || v_student.program);
  DBMS_OUTPUT.PUT_LINE('GPA: ' || v_student.gpa);
  
  DBMS_OUTPUT.PUT_LINE('Rows fetched: 1');
  
  EXCEPTION WHEN OTHERS THEN DBMS_OUTPUT.PUT_LINE('An error occurred. Error Code: ' || SQLCODE );
        DBMS_OUTPUT.PUT_LINE('Error Message: ' || SQLERRM);
END;


--7 

BEGIN
  UPDATE C2_STUDENTS
  SET gpa = gpa + 0.1
  WHERE program = 'Engineering';

  DBMS_OUTPUT.PUT_LINE('Rows updated: ' || SQL%ROWCOUNT);
END;


--8 

BEGIN
  DECLARE
    v_count NUMBER;
  BEGIN
    SELECT COUNT(*)
    INTO v_count
    FROM C2_STUDENTS
    WHERE program = 'Computer Science';

    DBMS_OUTPUT.PUT_LINE('Number of CS Students: ' || v_count);
    DBMS_OUTPUT.PUT_LINE('Rows processed: 1');

    EXCEPTION WHEN OTHERS THEN DBMS_OUTPUT.PUT_LINE('An error occurred. Error Code: ' || SQLCODE );
        DBMS_OUTPUT.PUT_LINE('Error Message: ' || SQLERRM);
  END;
END;


--9 

BEGIN
  DELETE FROM C2_STUDENTS
  WHERE gpa < 3.5;

  DBMS_OUTPUT.PUT_LINE('Rows deleted: ' || SQL%ROWCOUNT);
END;


--10

BEGIN
  DECLARE
    v_max_gpa NUMBER;
  BEGIN
    SELECT MAX(gpa)
    INTO v_max_gpa
    FROM C2_STUDENTS;

    DBMS_OUTPUT.PUT_LINE('Highest GPA: ' || v_max_gpa);
    DBMS_OUTPUT.PUT_LINE('Rows processed: 1');

    EXCEPTION WHEN OTHERS THEN DBMS_OUTPUT.PUT_LINE('An error occurred. Error Code: ' || SQLCODE );
        DBMS_OUTPUT.PUT_LINE('Error Message: ' || SQLERRM);
  END;
END;


--11 

BEGIN
  DECLARE
    v_date DATE;
  BEGIN
    SELECT MIN(enrollment_date)
    INTO v_date
    FROM C2_STUDENTS;

    DBMS_OUTPUT.PUT_LINE(
      'Earliest Enrollment Date: ' || TO_CHAR(v_date, 'YYYY-MM-DD')
    );
    DBMS_OUTPUT.PUT_LINE('Rows processed: 1');
    EXCEPTION WHEN OTHERS THEN DBMS_OUTPUT.PUT_LINE('An error occurred. Error Code: ' || SQLCODE );
        DBMS_OUTPUT.PUT_LINE('Error Message: ' || SQLERRM);
  END;
END;

--12 

BEGIN
  UPDATE C2_STUDENTS
  SET gpa = 4.0
  WHERE program = 'Medicine';

  DBMS_OUTPUT.PUT_LINE('Rows updated: ' || SQL%ROWCOUNT);
END;

--13 

BEGIN
  DECLARE
    v_total NUMBER;
  BEGIN
    SELECT COUNT(*)
    INTO v_total
    FROM C2_STUDENTS;

    DBMS_OUTPUT.PUT_LINE('Total Students: ' || v_total);
    DBMS_OUTPUT.PUT_LINE('Rows processed: 1');
  END;
END;


--14

DECLARE
  TYPE student_rec IS RECORD (
    first_name C2_STUDENTS.first_name%TYPE,
    last_name  C2_STUDENTS.last_name%TYPE,
    gpa        C2_STUDENTS.gpa%TYPE
  );

  v_student student_rec;
BEGIN
  SELECT first_name, last_name, gpa
  INTO v_student
  FROM C2_STUDENTS
  WHERE student_id = 5;

  DBMS_OUTPUT.PUT_LINE(
    'Name: ' || v_student.first_name || ' ' || v_student.last_name
  );
  DBMS_OUTPUT.PUT_LINE(
    'GPA: ' || TO_CHAR(v_student.gpa, '0.00')
  );
  DBMS_OUTPUT.PUT_LINE('Rows fetched: 1');
  EXCEPTION WHEN OTHERS THEN DBMS_OUTPUT.PUT_LINE('An error occurred. Error Code: ' || SQLCODE );
        DBMS_OUTPUT.PUT_LINE('Error Message: ' || SQLERRM);
END;

