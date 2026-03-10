--c0943138
--P04B
--Questions 2 & 3

--02

DECLARE
    v_semester_year   NUMBER := :ENTER_SEMESTER_YEAR;
    v_semester_term   VARCHAR2(2) := UPPER(:ENTER_SEMESTER_TERM);
    v_professor_no    NUMBER := :ENTER_PROFESSOR_NO;
    v_professor       gl_professors%ROWTYPE;
    v_semester_id     gl_semesters.semester_id%TYPE;
    TYPE rec_teaching IS RECORD (
        course_title gl_courses.course_title%TYPE,
        section_id   gl_sections.section_id%TYPE
    );
    CURSOR c_teaching (
        p_sem_id gl_sections.semester_id%TYPE,
        p_prof   gl_sections.professor_no%TYPE
    ) IS
        SELECT c.course_title,
               s.section_id
        FROM gl_sections s
        JOIN gl_courses c
          ON s.course_code = c.course_code
        WHERE s.semester_id = p_sem_id
          AND s.professor_no = p_prof
        ORDER BY c.course_title;

BEGIN
    SELECT semester_id
    INTO v_semester_id
    FROM gl_semesters
    WHERE semester_year = v_semester_year
      AND UPPER(semester_term) = v_semester_term;
    SELECT *
    INTO v_professor
    FROM gl_professors
    WHERE professor_no = v_professor_no;

    DBMS_OUTPUT.PUT_LINE('Teaching Load for ' || v_professor.first_name || ' ' || v_professor.last_name);
    DBMS_OUTPUT.PUT_LINE('------------------------------');
    DBMS_OUTPUT.PUT_LINE('Semester: ' || v_semester_year || v_semester_term);

    DBMS_OUTPUT.PUT_LINE('Course(s)                    Section(s)');
    DBMS_OUTPUT.PUT_LINE('---------------------------- ----------');

    FOR rec IN c_teaching(v_semester_id, v_professor_no) LOOP
        DBMS_OUTPUT.PUT_LINE(
            RPAD(rec.course_title, 28) || rec.section_id
        );
    END LOOP;

EXCEPTION WHEN NO_DATA_FOUND THEN DBMS_OUTPUT.PUT_LINE('No teaching load found for the given input.');
END;


--03

DECLARE
    v_section_id      gl_sections.section_id%TYPE := :ENTER_SECTION_ID;
    v_course_title    gl_courses.course_title%TYPE;
    v_semester_id     gl_sections.semester_id%TYPE;
    v_semester_year   gl_semesters.semester_year%TYPE;
    v_semester_term   gl_semesters.semester_term%TYPE;
    v_professor_no    gl_sections.professor_no%TYPE;
    v_professor       gl_professors%ROWTYPE;
    TYPE rec_student IS RECORD (
        student_no   gl_students.student_no%TYPE,
        student_name VARCHAR2(100)
    );

    CURSOR c_students(p_section_id gl_sections.section_id%TYPE) IS
        SELECT st.student_no, st.first_name || ' ' || st.last_name AS student_name
        FROM gl_enrollments e
        JOIN gl_students st
          ON e.student_no = st.student_no
        WHERE e.section_id = p_section_id
        ORDER BY st.student_no;

BEGIN
    SELECT c.course_title,
           s.semester_id,
           s.professor_no
    INTO v_course_title, v_semester_id, v_professor_no
    FROM gl_sections s
    JOIN gl_courses c
      ON s.course_code = c.course_code
    WHERE s.section_id = v_section_id;
    SELECT semester_year, semester_term
    INTO v_semester_year, v_semester_term
    FROM gl_semesters
    WHERE semester_id = v_semester_id;
    SELECT *
    INTO v_professor
    FROM gl_professors
    WHERE professor_no = v_professor_no;

    DBMS_OUTPUT.PUT_LINE('Class List for ' || v_course_title);
    DBMS_OUTPUT.PUT_LINE('Semester: ' || v_semester_year || v_semester_term);
    DBMS_OUTPUT.PUT_LINE('Instructor: ' || v_professor.first_name || ' ' || v_professor.last_name);
    DBMS_OUTPUT.PUT_LINE(RPAD('Student No',12) || 'Student Name');
    DBMS_OUTPUT.PUT_LINE(RPAD('----------',12) || '------------');

    FOR rec IN c_students(v_section_id) LOOP
        DBMS_OUTPUT.PUT_LINE(RPAD(rec.student_no,12) || rec.student_name);
    END LOOP;

EXCEPTION WHEN NO_DATA_FOUND THEN DBMS_OUTPUT.PUT_LINE('No students found for this section.');
END;

