:- module(main, [start/0]).

:- use_module(inference_engine, [reset_memory/0]).
:- use_module(knowledge_base, [hypothesis/2]).

% ============================================================================
% SESSION CONTROLLER
% ============================================================================

start :-
    reset_memory,
    writeln('===================================================='),
    writeln('     PC Hardware Troubleshooting Expert System      '),
    writeln('===================================================='),
    writeln('Answer each question with yes, no, or why.'),
    (   hypothesis(Diagnosis, Remedy)
    ->  format('~n>>> DIAGNOSIS: ~w~n', [Diagnosis]),
        format('>>> RECOMMENDED ACTION: ~w~n', [Remedy])
    ;   writeln('\nUnable to determine a diagnosis.')
    ),
    reset_memory.
