*** Settings ***
Resource    ./resources/login_resources.robot


*** Test Cases ***
Order Pizza Test case
    Pizza With Valid User
    Sleep    time_=5s
    Verify Redirect to Pizza Order Page
    Sleep    time_=5s
    Verify Wait API Call in Pizza Order Page
    Radio Pizza Size Selection    lable_size=size-large
    Click Element    locator=//label[@for='topping-cheese']
    Checkbox Pizza Toppings    topping-cheese    topping-mushroom
    


*** Keywords ***
Verify Redirect to Pizza Order Page
    Click Element    locator=//a[normalize-space()='Open pizza order']
    Wait Until Location Is    expected=https://automatedtestweb.vercel.app/home/order-pizza
    Location Should Contain    expected=/order-pizza

Verify Wait API Call in Pizza Order Page
    Wait Until Element Contains    locator=//h2[@id='order-title']    text=Pizza order form
    Element Text Should Be    locator=//h2[@id='order-title']    expected=Pizza order form

Radio Pizza Size Selection
    [Arguments]    ${lable_size}
    Click Element    locator=//label[@for='${lable_size}']
# //label[@for='size-small']
# //label[@for='size-medium']
# //label[@for='size-large']

Checkbox Pizza Toppings
    [Arguments]    @{lab_toppings}
    FOR    ${topping}    IN    @{lab_toppings}
        Sleep    3s
        Click Element   //label[@for='${topping}']
        Checkbox Should Be Selected    //input[@id='${topping}']
    END

    