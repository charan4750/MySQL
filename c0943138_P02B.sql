--P02B
--c0943138
--Questions 1 to 8

--01

DECLARE
    v_section_id  NUMBER := :ENTER_SECTION_ID;
    v_student_cnt NUMBER;
BEGIN
    SELECT COUNT(*)
    INTO v_student_cnt
    FROM gl_enrollments
    WHERE section_id = v_section_id;
    DBMS_OUTPUT.PUT_LINE('There are ' || v_student_cnt || ' students in section ' || v_section_id);
END;

--02

DECLARE
    v_section_id  NUMBER := :ENTER_SECTION_ID;  
    v_avg_grade   NUMBER;
BEGIN
    SELECT AVG(numeric_grade)
    INTO v_avg_grade
    FROM gl_enrollments
    WHERE section_id = v_section_id;
    DBMS_OUTPUT.PUT_LINE('The average grade in section ' || v_section_id || ' is ' || ROUND(v_avg_grade));
END;

--03

DECLARE
    v_course_code  VARCHAR2(20) := :ENTER_COURSE_CODE;  
    v_section_cnt  NUMBER;
BEGIN
    
    SELECT COUNT(*)
    INTO v_section_cnt
    FROM gl_sections  
    WHERE UPPER(course_code) = UPPER(v_course_code);
    DBMS_OUTPUT.PUT_LINE('There are ' || v_section_cnt || ' section(s) offered in course ' || UPPER(v_course_code));
END;

--04

CREATE OR REPLACE VIEW gl_stdV1 AS
SELECT 
    s.student_no,
    s.first_name || ' ' || s.last_name AS student_name,
    s.major_code,
    (SELECT program_name 
     FROM gl_programs p
     WHERE p.program_code = s.major_code) AS major_name,
    e.section_id,
    c.course_title,
    e.numeric_grade,
    e.letter_grade,
    (SELECT first_name || ' ' || last_name
     FROM gl_professors pr
     WHERE pr.professor_no = sec.professor_no) AS professor_name
FROM gl_students s
JOIN gl_enrollments e ON s.student_no = e.student_no
JOIN gl_sections sec ON e.section_id = sec.section_id
JOIN gl_courses c ON sec.course_code = c.course_code;

DECLARE
    v_student_no   NUMBER := :ENTER_STUDENT_NO;  
    v_section_id   NUMBER := :ENTER_SECTION_ID;  
    v_record       gl_stdV1%ROWTYPE;
BEGIN
    SELECT *
    INTO v_record
    FROM gl_stdV1
    WHERE student_no = v_student_no
      AND section_id = v_section_id;

    DBMS_OUTPUT.PUT_LINE('Student Grade: ' || TO_CHAR(SYSDATE, 'Day, Month DD, YYYY'));
    DBMS_OUTPUT.PUT_LINE('-----------------------------------');
    DBMS_OUTPUT.PUT_LINE('Student: ' || v_record.student_name);
    DBMS_OUTPUT.PUT_LINE('Major: ' || v_record.major_name);
    DBMS_OUTPUT.PUT_LINE('Course: ' || v_record.course_title);
    DBMS_OUTPUT.PUT_LINE('Section: ' || v_record.section_id);
    DBMS_OUTPUT.PUT_LINE('Professor: ' || v_record.professor_name);
    DBMS_OUTPUT.PUT_LINE('Grade: ' || v_record.letter_grade);
EXCEPTION
    WHEN NO_DATA_FOUND THEN
        DBMS_OUTPUT.PUT_LINE('No record found for student ' || v_student_no || ' in section ' || v_section_id);
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('Unexpected error: ' || SQLERRM);
END;

--05

CREATE OR REPLACE VIEW GL_PROV1 AS
SELECT
    professor_no,
    first_name || ' ' || last_name AS professor_name,
    office_no,
    office_ext,
    (SELECT school_name 
     FROM gl_schools s
     WHERE s.school_code = p.school_code) AS school_name
FROM gl_professors p;


DECLARE
    v_professor_no  NUMBER := :ENTER_PROFESSOR_NO; 
    v_record        GL_PROV1%ROWTYPE;

BEGIN
    SELECT *
    INTO v_record
    FROM GL_PROV1
    WHERE professor_no = v_professor_no;

    DBMS_OUTPUT.PUT_LINE('Professor Information');
    DBMS_OUTPUT.PUT_LINE('---------------------');
    DBMS_OUTPUT.PUT_LINE('Professor no: ' || v_record.professor_no);
    DBMS_OUTPUT.PUT_LINE('Name: ' || v_record.professor_name);
    DBMS_OUTPUT.PUT_LINE('Office no: ' || v_record.office_no);
    DBMS_OUTPUT.PUT_LINE('Office ext: ' || v_record.office_ext);
    DBMS_OUTPUT.PUT_LINE('School name: ' || v_record.school_name);

EXCEPTION
    WHEN NO_DATA_FOUND THEN
        DBMS_OUTPUT.PUT_LINE('No professor found with number ' || v_professor_no);
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('Unexpected error: ' || SQLERRM);
END;

--06

DECLARE
    v_prof gl_professors_copy%ROWTYPE;
BEGIN
    v_prof.professor_no := :ENTER_PROFESSOR_NO;
    v_prof.first_name := INITCAP(LOWER(:ENTER_FIRST_NAME));
    v_prof.last_name  := INITCAP(LOWER(:ENTER_LAST_NAME));
    v_prof.office_no  := :ENTER_OFFICE_NO;
    v_prof.office_ext := :ENTER_OFFICE_EXT;
    v_prof.school_code := UPPER(:ENTER_SCHOOL_CODE);

    INSERT INTO gl_professors_copy
    VALUES v_prof;

    DBMS_OUTPUT.PUT_LINE('Professor Added');
    DBMS_OUTPUT.PUT_LINE('---------------');
    DBMS_OUTPUT.PUT_LINE('Professor no: ' || v_prof.professor_no);
    DBMS_OUTPUT.PUT_LINE('First name: ' || v_prof.first_name);
    DBMS_OUTPUT.PUT_LINE('Last name: ' || v_prof.last_name);
    DBMS_OUTPUT.PUT_LINE('Office no: ' || v_prof.office_no);
    DBMS_OUTPUT.PUT_LINE('Office ext: ' || v_prof.office_ext);
    DBMS_OUTPUT.PUT_LINE('School code: ' || v_prof.school_code);

EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('Error: ' || SQLERRM);
END;

--07

DECLARE
    v_prof_old gl_professors_copy%ROWTYPE;
    v_new_office_no gl_professors_copy.office_no%TYPE := :ENTER_NEW_OFFICE_NO;
    v_new_office_ext gl_professors_copy.office_ext%TYPE := :ENTER_NEW_OFFICE_EXT;
BEGIN
    SELECT * INTO v_prof_old
    FROM gl_professors_copy
    WHERE professor_no = :ENTER_NEW_PROFESSOR_NO;

    UPDATE gl_professors_copy
    SET office_no = v_new_office_no,
        office_ext = v_new_office_ext
    WHERE professor_no = :ENTER_NEW_PROFESSOR_NO;

    DBMS_OUTPUT.PUT_LINE('Professor Updated');
    DBMS_OUTPUT.PUT_LINE('-----------------');
    DBMS_OUTPUT.PUT_LINE('Professor no: ' || v_prof_old.professor_no);
    DBMS_OUTPUT.PUT_LINE('First name: ' || v_prof_old.first_name);
    DBMS_OUTPUT.PUT_LINE('Last name: ' || v_prof_old.last_name);
    DBMS_OUTPUT.PUT_LINE('Old Office no: ' || v_prof_old.office_no);
    DBMS_OUTPUT.PUT_LINE('Old Office ext: ' || v_prof_old.office_ext);
    DBMS_OUTPUT.PUT_LINE('School code: ' || v_prof_old.school_code);
    DBMS_OUTPUT.PUT_LINE('New office no: ' || v_new_office_no);
    DBMS_OUTPUT.PUT_LINE('New office ext: ' || v_new_office_ext);

EXCEPTION
    WHEN NO_DATA_FOUND THEN
        DBMS_OUTPUT.PUT_LINE('Error: Professor not found.');
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('Error: ' || SQLERRM);
END;

--08

DECLARE
    v_prof gl_professors_copy%ROWTYPE;
BEGIN
    SELECT * INTO v_prof
    FROM gl_professors_copy
    WHERE professor_no = :ENTER_PROFESSOR_NO;

    DELETE FROM gl_professors_copy
    WHERE professor_no = :ENTER_PROFESSOR_NO;

    DBMS_OUTPUT.PUT_LINE('Professor Deleted');
    DBMS_OUTPUT.PUT_LINE('-----------------');
    DBMS_OUTPUT.PUT_LINE('Professor no: ' || v_prof.professor_no);
    DBMS_OUTPUT.PUT_LINE('First name: ' || v_prof.first_name);
    DBMS_OUTPUT.PUT_LINE('Last name: ' || v_prof.last_name);
    DBMS_OUTPUT.PUT_LINE('Office no: ' || v_prof.office_no);
    DBMS_OUTPUT.PUT_LINE('Office ext: ' || v_prof.office_ext);
    DBMS_OUTPUT.PUT_LINE('School code: ' || v_prof.school_code);

EXCEPTION
    WHEN NO_DATA_FOUND THEN
        DBMS_OUTPUT.PUT_LINE('Error: Professor not found.');
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('Error: ' || SQLERRM);
END;

