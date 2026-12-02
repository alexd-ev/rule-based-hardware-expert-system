:- module(knowledge_base, [
    hypothesis/2
]).

:- use_module(inference_engine, [verify/2]).

% ============================================================================
% DIAGNOSTIC RULES
% ============================================================================

hypothesis(dead_power_supply,
    'Check the power outlet, wall switch, and PSU toggle switch. If all are on, test or replace the Power Supply Unit (PSU).') :-
    verify(power_button_pressed, 'Did you press the power button?'),
    verify(no_lights_or_fans, 'Are there no lights, beeps, or fan spins when pressing power?'),
    verify(outlet_working, 'Does the wall outlet work with another device (like a lamp)?').

hypothesis(loose_ram_or_gpu,
    'Power off completely, unplug the PC, and re-seat your RAM sticks and Graphics Card firmly into their slots.') :-
    verify(fans_spin_no_display, 'Do the fans spin and lights turn on, while the screen stays completely black?'),
    verify(beep_codes_heard, 'Do you hear repeating short or long beeps from the motherboard?').

hypothesis(monitor_or_cable_issue,
    'Check that the monitor is turned on, set to the right input (HDMI/DP), and plugged into the GPU (not the motherboard).') :-
    verify(fans_spin_no_display, 'Do the fans spin and lights turn on, while the screen stays completely black?'),
    \+ verify(beep_codes_heard, 'Do you hear repeating short or long beeps from the motherboard?'),
    verify(capslock_responds, 'Does the Caps Lock light on your keyboard toggle on and off when pressed?').

hypothesis(cpu_overheating,
    'Clean dust from the CPU cooler and case fans, check that the CPU fan is spinning, and reapply thermal paste.') :-
    verify(boots_to_os, 'Does the computer successfully boot into your operating system?'),
    verify(random_shutdowns, 'Does the computer suddenly shut off completely under heavy load or gaming?'),
    verify(high_temps_or_loud_fans, 'Are the fans running at maximum speed or is the case unusually hot?').

hypothesis(failing_storage_drive,
    'Back up your critical files immediately. Run a SMART disk health check and prepare to replace your SSD/HDD.') :-
    verify(boots_to_os, 'Does the computer successfully boot into your operating system?'),
    verify(slow_and_freezing, 'Does the system freeze frequently or take an unusually long time to open files?'),
    verify(disk_errors_or_clicking, 'Do you see "Boot Device Not Found" errors, blue screens, or hear clicking noises?').

hypothesis(corrupted_os_or_driver,
    'Boot into Safe Mode, roll back any recent driver updates, and run system file repair tools (e.g., sfc /scannow).') :-
    verify(boots_to_os, 'Does the computer successfully boot into your operating system?'),
    verify(blue_screen_after_update, 'Did the crashes or blue screens start right after a software or driver update?').

% Fallback diagnosis if no specific rule matches
hypothesis(unknown_issue,
    'No specific hardware fault matched your symptoms. Consider running a full hardware diagnostic or consulting a technician.').
