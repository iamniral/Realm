*** Settings ***
Resource          ../../Config/Android_config.resource
Resource          ../../Resources/Android_keywords.resource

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