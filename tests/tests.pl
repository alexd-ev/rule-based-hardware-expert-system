:- module(tests, [run_all_tests/0]).

% Register the parent directory so SWI-Prolog finds the project modules
:- prolog_load_context(directory, TestDir),
   file_directory_name(TestDir, RootDir),
   asserta(user:file_search_path(project, RootDir)).

:- use_module(library(plunit)).
:- use_module(project(inference_engine), [reset_memory/0]).
:- use_module(project(knowledge_base), [hypothesis/2]).

% Helper to run the entire test suite cleanly
run_all_tests :-
    run_tests.

:- begin_tests(hardware_expert_system, [setup(reset_memory), cleanup(reset_memory)]).

simulate_answers(Answers) :-
    reset_memory,
    forall(
        member(Ans-Symptom, Answers),
        assertz(inference_engine:known(Ans, Symptom, 'Simulated question'))
    ).

% ----------------------------------------------------------------------------
% 1. TEST SPECIFIC DIAGNOSES
% ----------------------------------------------------------------------------

test(dead_power_supply) :-
    simulate_answers([
        yes-power_button_pressed,
        yes-no_lights_or_fans,
        yes-outlet_working
    ]),
    once(hypothesis(Diagnosis, _)),
    assertion(Diagnosis == dead_power_supply).

test(loose_ram_or_gpu) :-
    simulate_answers([
        no-power_button_pressed,
        yes-fans_spin_no_display,
        yes-beep_codes_heard
    ]),
    once(hypothesis(Diagnosis, _)),
    assertion(Diagnosis == loose_ram_or_gpu).

test(monitor_or_cable_issue) :-
    simulate_answers([
        no-power_button_pressed,
        yes-fans_spin_no_display,
        no-beep_codes_heard,
        yes-capslock_responds
    ]),
    once(hypothesis(Diagnosis, _)),
    assertion(Diagnosis == monitor_or_cable_issue).

test(cpu_overheating) :-
    simulate_answers([
        no-power_button_pressed,
        no-fans_spin_no_display,
        yes-boots_to_os,
        yes-random_shutdowns,
        yes-high_temps_or_loud_fans
    ]),
    once(hypothesis(Diagnosis, _)),
    assertion(Diagnosis == cpu_overheating).

test(failing_storage_drive) :-
    simulate_answers([
        no-power_button_pressed,
        no-fans_spin_no_display,
        yes-boots_to_os,
        no-random_shutdowns,
        yes-slow_and_freezing,
        yes-disk_errors_or_clicking
    ]),
    once(hypothesis(Diagnosis, _)),
    assertion(Diagnosis == failing_storage_drive).

test(corrupted_os_or_driver) :-
    simulate_answers([
        no-power_button_pressed,
        no-fans_spin_no_display,
        yes-boots_to_os,
        no-random_shutdowns,
        no-slow_and_freezing,
        yes-blue_screen_after_update
    ]),
    once(hypothesis(Diagnosis, _)),
    assertion(Diagnosis == corrupted_os_or_driver).

% ----------------------------------------------------------------------------
% 2. TEST FALLBACK & EDGE CASES
% ----------------------------------------------------------------------------

test(fallback_unknown_issue) :-
    simulate_answers([
        no-power_button_pressed,
        no-fans_spin_no_display,
        no-boots_to_os
    ]),
    once(hypothesis(Diagnosis, _)),
    assertion(Diagnosis == unknown_issue).

test(memory_reset_clears_facts) :-
    assertz(inference_engine:known(yes, test_symptom, 'Test?')),
    reset_memory,
    \+ inference_engine:known(_, _, _).

:- end_tests(hardware_expert_system).
