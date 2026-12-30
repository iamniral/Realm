*** Settings ***
Resource          ../../Config/Android_config.resource
Resource          ../../Resources/Android_keywords.resource



Suite Setup       Suite And Device Setup
Suite Teardown    Suite And Device Teardown

*** Test Cases ***
Verify User Can Switch To Testing Endpoint And Login
    [Documentation]    Unlocks developer settings, switc    hes to the testing end point,and attempts a login.
    [Tags]    smoke
    
#    Switch To The Testing Endpoint
    Ensure Testing Endpoint And Login