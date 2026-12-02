# Rule Based Hardware Expert System
## Overview
My rule based hardware expert system written in Prolog using conditional rules and user prompts. It models a computer hardware troubleshooting advisor using backward chaining, dynamic memory so it never asks the same question twice, and a 'why' explanation feature so users can see the reasoning behind every question.

## Technical Specification
[SWI-Prolog](https://www.swi-prolog.org/) is required to run the code. Call the SWI-Prolog interpreter and pass the script file, execute the goal predicate (`start`) and exit cleanly once diagnosis is found by running this command in a terminal:
```bash
swipl -s main.pl -g start -t halt
```
Testing suite:
```bash
swipl -s tests/tests.pl -g run_all_tests -t halt
```

## Libraries
* `PlUnit` (Prolog testing framework)

## Project Structure
```
rule-based-hardware-expert-system/
├── tests/
│   └── tests.pl                            - Unit tests
├── LICENSE                                 - GPL-3.0 licence
├── README.md                               - Documentation
├── inference_engine.pl                     - Prolog rules for response handling
├── knowledge_base.pl                       - Prolog database of potential diagnoses
└── main.pl                                 - Main script entrypoint
```

# Author
`alexd-ev` (Alex Davidson)

Copyright Alex Davidson (c) 2026
