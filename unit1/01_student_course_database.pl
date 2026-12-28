:- module(student_course_database,
          [student/2, course/2, enrolled/2, enrolled_in/2,
           classmates/2, students_in_course/2, demo/0]).
% Facts: student(Id, Name), course(Code, Title), enrolled(Id, Code).
student(s1, student_1).
student(s2, student_2).
student(s3, student_3).
student(s4, student_4).
course(ai_ml, 'Introduction to Artificial Intelligence and Machine Learning').
course(mathematics, 'Mathematics').
course(programming, 'Programming Fundamentals').
enrolled(s1, ai_ml).
enrolled(s1, programming).
enrolled(s2, ai_ml).
enrolled(s2, mathematics).
enrolled(s3, programming).
enrolled(s4, mathematics).
% Rules: derive new relationships from facts.
enrolled_in(Name, Title) :-
    student(Id, Name), enrolled(Id, Code), course(Code, Title).
classmates(Name1, Name2) :-
    student(Id1, Name1), student(Id2, Name2),
    dif(Id1, Id2),
    once((enrolled(Id1, Code), enrolled(Id2, Code))).
students_in_course(Code, Names) :-
    course(Code, _),
    findall(Name, (enrolled(Id, Code), student(Id, Name)), Names).
demo :-
    writeln('Courses taken by student_1:'),
    forall(enrolled_in(student_1, Title), format('  ~w~n', [Title])),
    students_in_course(ai_ml, Names),
    format('Students enrolled in AI-ML: ~w~n', [Names]).
