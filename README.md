# Robot Framework Selenium Learning Project

This repository contains Robot Framework practice tests using `SeleniumLibrary`.
The tests cover basic Robot Framework syntax, variables, custom keywords,
shared resource files, browser automation, login flows, form validation,
screenshots, and a simple pizza ordering workflow.

## Project Structure

```text
.
├── learning1/
│   ├── l1.robot
│   ├── l2.robot
│   ├── l3.robot
│   ├── l4.robot
│   ├── l6.robot
│   ├── l7.robot
│   └── resources/
│       └── login_resources.robot
├── robot_learnging/
│   ├── l1_MyFirstTest.robot
│   ├── l2_MyOpenBrowser.robot
│   ├── l3_MyVariable.robot
│   ├── l4_MyCustomerKeyword.robot
│   ├── l5_MyRources.robot
│   ├── l6_MyShouldContainPass.robot
│   ├── l7_MyShouldContainFail.robot
│   ├── l8_MyShouldBe.robot
│   ├── l9_MyPizzaOrdering.robot
│   ├── l10_multiple_cases.robot
│   ├── l11_capture_screen.robot
│   └── resources/
│       └── login_resources.robot
└── results/
```

## Requirements

- Python 3.12 or newer
- Robot Framework
- SeleniumLibrary
- Google Chrome
- ChromeDriver compatible with your installed Chrome version

If you use the included virtual environment, activate it first:

```bash
source .venv/bin/activate
```

If dependencies are not installed yet:

```bash
pip install robotframework robotframework-seleniumlibrary
```

## Running Tests

Run all Robot Framework tests:

```bash
robot -d results robot_learnging
```

Run one test file:

```bash
robot -d results robot_learnging/l10_multiple_cases.robot
```

Run the screenshot example:

```bash
robot -d results robot_learnging/l11_capture_screen.robot
```

Robot Framework creates these reports in `results/`:

- `log.html`
- `report.html`
- `output.xml`
- screenshots, when captured by tests

## Test Targets

Some tests use public demo sites:

- `https://the-internet.herokuapp.com/login`
- `https://automatedtestweb.vercel.app/home/login`

Some tests use a local web app:

- `http://127.0.0.1:8000/home/login/`

Before running local pizza login or ordering tests, make sure that local app is
running on port `8000`.

## Shared Test Data

The main shared resource file is:

```text
robot_learnging/resources/login_resources.robot
```

It stores browser settings, URLs, usernames, passwords, and reusable login
keywords such as:

- `Login with Valid User`
- `Pizza Login with Valid User`

## Git Notes

The repository ignores generated and local-only files such as:

- `.venv/`
- `results/`
- `.DS_Store`
- Robot Framework report output files
- Selenium screenshots

