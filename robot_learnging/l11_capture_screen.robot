*** Settings ***
Library    SeleniumLibrary

*** Test Cases ***
Capture Login Page
    Open Browser    https://automatedtestweb.vercel.app/home/login  chrome
    Maximize Browser Window

    Capture Page Screenshot

    Close Browser