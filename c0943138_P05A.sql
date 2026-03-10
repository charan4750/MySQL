--c0943138
--P0503
--Questions 3 & 4

--03

DECLARE
    v_program_code      gl_programs.program_code%TYPE;
    v_new_program_name  gl_programs.program_name%TYPE;
BEGIN
    v_program_code     := :ENTER_PROGRAM_CODE;
    v_new_program_name := :ENTER_NEW_PROGRAM_NAME;
    UPDATE gl_programs
    SET program_name = v_new_program_name
    WHERE program_code = v_program_code;
    IF SQL%ROWCOUNT = 0 THEN
        RAISE NO_DATA_FOUND;
    END IF;
    DBMS_OUTPUT.PUT_LINE('Program name updated successfully.');
EXCEPTION
    WHEN NO_DATA_FOUND THEN
        DBMS_OUTPUT.PUT_LINE('Program ' || v_program_code || ' does not exist.');
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE(SQLERRM);
END;

--04

DECLARE
    v_major_code gl_students.major_code%TYPE;
    v_student    gl_students%ROWTYPE;
BEGIN
    v_major_code := :ENTER_MAJOR_CODE;
    SELECT *
    INTO v_student
    FROM gl_students
    WHERE major_code = v_major_code;
    DBMS_OUTPUT.PUT_LINE(v_student.first_name || ' ' || v_student.last_name);
EXCEPTION
    WHEN TOO_MANY_ROWS THEN
        DBMS_OUTPUT.PUT_LINE('Request returned multiple rows');
    WHEN NO_DATA_FOUND THEN
        DBMS_OUTPUT.PUT_LINE('No students found for Major ' || v_major_code);
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('An unknown error occurred. Contact software support.');
END;

