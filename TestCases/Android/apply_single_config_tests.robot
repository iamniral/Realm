*** Settings ***
Resource          ../../Config/Android_config.resource
Resource          ../../Resources/Android_keywords.resource

Test Setup        Suite And Device Setup
Test Teardown     Suite And Device Teardown


*** Test Cases ***
Verify User Can apply configuration profile sucssfully 
    [Documentation]    Apply configuration profile
    [Tags]    smoke

#    Switch To The Testing Endpoint
#    Login Mobile App
    Ensure Testing Endpoint And Login
    Open Config Screen   
    Select Config profile
    Apply Config Profile and Validate Result
    Go back to home page