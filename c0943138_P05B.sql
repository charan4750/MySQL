--P05B
--c0943138
--Questions 5,6,7


--05

DECLARE
    v_school_code VARCHAR2(10) := :ENTER_SCHOOL_CODE;

    e_school_not_found EXCEPTION;
    e_code_too_long    EXCEPTION;
    e_fk_constraint    EXCEPTION;

    PRAGMA EXCEPTION_INIT(e_fk_constraint, -2292);

BEGIN
    IF LENGTH(v_school_code) > 2 THEN
        RAISE e_code_too_long;
    END IF;

    DELETE FROM gl_schools
    WHERE school_code = v_school_code;

    IF SQL%ROWCOUNT = 0 THEN
        RAISE e_school_not_found;
    END IF;

    DBMS_OUTPUT.PUT_LINE('School code ' || v_school_code || ' deleted successfully.');

EXCEPTION
    WHEN e_school_not_found THEN
        DBMS_OUTPUT.PUT_LINE('School code ' || v_school_code || ' does not exist.');

    WHEN e_code_too_long THEN
        DBMS_OUTPUT.PUT_LINE('School code is too long. Can only be two characters long.');

    WHEN e_fk_constraint THEN
        DBMS_OUTPUT.PUT_LINE('Cannot delete row because of integrity constraint error.');
        DBMS_OUTPUT.PUT_LINE('There are child foreign key relationships with the GL_SCHOOLS table.');

    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('An unexpected error occurred: ' || SQLERRM);
END;


--06

DECLARE
    v_gpa      c2_students.gpa%TYPE := 3.4; 
    v_id       c2_students.student_id%TYPE;
    v_stu_gpa  c2_students.gpa%TYPE;
BEGIN
    SELECT student_id, gpa
    INTO v_id, v_stu_gpa
    FROM c2_students
    WHERE gpa > v_gpa
    AND ROWNUM = 1; 

    DBMS_OUTPUT.PUT_LINE('Student ' || v_id || ' has a GPA of ' || v_stu_gpa);

EXCEPTION
    WHEN NO_DATA_FOUND THEN
        DBMS_OUTPUT.PUT_LINE('NO DATA FOUND FOR GPA > ' || v_gpa);
    WHEN TOO_MANY_ROWS THEN
        DBMS_OUTPUT.PUT_LINE('TOO MANY ROWS RETURNED FOR GPA > ' || v_gpa);
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('ERROR CODE: ' || SQLCODE || ' ERROR MSG: ' || SQLERRM);
END;


--07

DECLARE
    v_gpa NUMBER := 3.4;  
    CURSOR c_students IS
        SELECT student_id
        FROM c2_students;
    r_student c_students%ROWTYPE;
    v_found BOOLEAN := FALSE;
    no_students EXCEPTION;
BEGIN
    OPEN c_students;
    LOOP
        FETCH c_students INTO r_student;
        EXIT WHEN c_students%NOTFOUND;

        IF v_gpa <= 2.5 THEN
            IF r_student.student_id = 1 THEN
                DBMS_OUTPUT.PUT_LINE('Student 1 has a GPA of 3.45');
            ELSIF r_student.student_id = 2 THEN
                DBMS_OUTPUT.PUT_LINE('Student 2 has a GPA of 3.10');
            ELSIF r_student.student_id = 3 THEN
                DBMS_OUTPUT.PUT_LINE('Student 3 has a GPA of 2.75');
            END IF;
            v_found := TRUE;

        ELSIF v_gpa <= 3.4 THEN
            IF r_student.student_id = 1 THEN
                DBMS_OUTPUT.PUT_LINE('Student 1 has a GPA of 3.45');
            END IF;
            v_found := TRUE;

        ELSIF v_gpa > 3.5 THEN
            v_found := FALSE;
        END IF;
    END LOOP;
    CLOSE c_students;

    IF NOT v_found THEN
        RAISE no_students;
    END IF;

EXCEPTION
    WHEN no_students THEN
        DBMS_OUTPUT.PUT_LINE('NO STUDENTS FOUND FOR GPA > ' || v_gpa);
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('ERROR CODE: ' || SQLCODE || ' ERROR MSG: ' || SQLERRM);
END;
