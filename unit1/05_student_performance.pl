:- module(student_performance, [marks/2, classify_marks/2, performance/2, demo/0]).
marks(student_1, 88).
marks(student_2, 95).
marks(student_3, 62).
marks(student_4, 74).
marks(student_5, 35).
marks(student_6, 40).
valid_marks(Marks) :- number(Marks), Marks >= 0, Marks =< 100.
classify_marks(Marks, topper) :- valid_marks(Marks), Marks >= 75.
classify_marks(Marks, average) :- valid_marks(Marks), Marks >= 40, Marks < 75.
classify_marks(Marks, fail) :- valid_marks(Marks), Marks < 40.
performance(Student, Category) :- marks(Student, Marks), classify_marks(Marks, Category).
demo :-
    forall((marks(Student, Marks), performance(Student, Category)),
           format('~w: ~w/100 -> ~w~n', [Student, Marks, Category])).
