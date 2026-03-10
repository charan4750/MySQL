--c0943138
--P04A


--P0401

DECLARE
    CURSOR c_courses IS
        SELECT course_code, course_title
        FROM gl_courses
        ORDER BY course_code;
    v_course c_courses%ROWTYPE;
BEGIN
    DBMS_OUTPUT.PUT_LINE(
        RPAD('Course Code', 15) || 'Course Title'
    );
    DBMS_OUTPUT.PUT_LINE(
        RPAD('-----------', 15) || '------------'
    );
    OPEN c_courses;
    LOOP
        FETCH c_courses INTO v_course;
        EXIT WHEN c_courses%NOTFOUND;

        DBMS_OUTPUT.PUT_LINE(
            RPAD(v_course.course_code, 15) || v_course.course_title
        );
    END LOOP;
    CLOSE c_courses;
END;

