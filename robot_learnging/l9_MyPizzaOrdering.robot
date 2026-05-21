*** Settings ***
Library    SeleniumLibrary
Resource    ./resources/login_resources.robot

*** Test Cases ***
Test Pizza Ordering
    Pizza Login with Valid User
    Click Element    css:a[href="/home/order-pizza/"]
    Wait Until Location Contains    /order-pizza
    Wait Until Element Is Visible    //h2[@id='order-title']
    Page Should Contain    Create a simple pizza order and submit it.
    Pizza Size Selection    size-medium
    Pizza Topping Checkboxes    topping-cheese    topping-mushroom
    Pizza Quanlity Input    10
    Pizza Select Option    Delivery
    Click Button    css:button[type='submit']
    Sleep    2s
    Element Should Be Visible    //button[@id='purchase-button']
    Click Button    //button[@id='purchase-button']
    Page Should Contain    Your pizza purchase is complete.
    Sleep    5s

*** Keywords ***
Pizza Size Selection
...    [Arguments]            ${label_size}
        Click Element    //label[@for='${label_size}']

Pizza Topping Checkboxes
    [Arguments]    @{lab_toppings}
    FOR    ${topping}    IN    @{lab_toppings}
        Sleep    3s
        Click Element   //label[@for='${topping}']
        Checkbox Should Be Selected    //input[@id='${topping}']
    END

Pizza Quanlity Input
    [Arguments]    ${quanlity}
    Input Text    locator=//input[@id='quantity']    text=${quanlity}

Pizza Select Option
    [Arguments]    ${option}
    Select From List By Label    id:delivery    ${option}