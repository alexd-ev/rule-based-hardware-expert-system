:- module(inference_engine, [
    verify/2,
    reset_memory/0
]).

:- dynamic known/3.

% ============================================================================
% MEMORY & VERIFICATION
% ============================================================================

reset_memory :-
    retractall(known(_, _, _)).

verify(Symptom, QuestionText) :-
    (   known(yes, Symptom, _) -> true
    ;   known(no, Symptom, _)  -> fail
    ;   ask(Symptom, QuestionText)
    ).

% ============================================================================
% USER PROMPTS & EXPLANATIONS
% ============================================================================

ask(Symptom, QuestionText) :-
    format('~nQuestion: ~w (yes / no / why)~n> ', [QuestionText]),
    read_line_to_string(user_input, RawInput),
    string_lower(RawInput, Input),
    handle_response(Input, Symptom, QuestionText).

handle_response("yes", Symptom, QuestionText) :- !,
    assertz(known(yes, Symptom, QuestionText)).
handle_response("y", Symptom, QuestionText) :- !,
    assertz(known(yes, Symptom, QuestionText)).

handle_response("no", Symptom, QuestionText) :- !,
    assertz(known(no, Symptom, QuestionText)),
    fail.
handle_response("n", Symptom, QuestionText) :- !,
    assertz(known(no, Symptom, QuestionText)),
    fail.

handle_response("why", Symptom, QuestionText) :- !,
    explain_why(Symptom),
    ask(Symptom, QuestionText).

handle_response(_, Symptom, QuestionText) :-
    writeln('Please answer with ''yes'', ''no'', or ''why''.'),
    ask(Symptom, QuestionText).

explain_why(Symptom) :-
    writeln('\n--- Reasoning Trace ---'),
    format('I am checking ''~w'' to test a potential diagnosis.~n', [Symptom]),
    findall(Q, known(yes, _, Q), YesList),
    (   YesList \= []
    ->  writeln('Confirmed symptoms so far:'),
        forall(member(Item, YesList), format('  + ~w~n', [Item]))
    ;   writeln('No symptoms have been confirmed yet.')
    ),
    writeln('-----------------------').
