*** Settings ***
Library    SeleniumLibrary

*** Test Cases ***
Open Browser Test case
    Open Browser    https://the-internet.herokuapp.com/login    Chrome
    Input Text      locator=//*[@id="username"]    text=tomsmith
    Input Password    locator=//input[@id='password']    password=SuperSecretPassword!
    Sleep    time_=5s
    Click Button    locator=//button[@type='submit']

Open Browser Login Failed
    Open Browser    https://the-internet.herokuapp.com/login    Chrome
    Input Text      locator=//*[@id="username"]    text=tomsmith
    Input Password    locator=//input[@id='password']    password=failedpassword
    Sleep    time_=5s
    Click Button    locator=//button[@type='submit']
    Sleep    time_=3s
    Page Should Contain    Your username is invalid!