*** Settings ***
Resource          ../../Config/Android_config.resource
Resource          ../../Resources/Android_keywords.resource
#Resource         ../Resources/Firmware_keywords.resource
#Library     SerialLibrary    # Add this line

Test Setup        Suite And Device Setup
Test Teardown     Suite And Device Teardown

*** Test Cases ***
Connect Verify UID And Trigger Fast Search With Retry On Failure
    Switch To The Testing Endpoint
    Login Mobile App
    Give The Permission
    [Documentation]    Selects device, connects, verifies UID, checks Active state, verifies START FAST SEARCH disabled with Wi-Fi ON, enables with Wi-Fi OFF, clicks START FAST SEARCH, and retries connection if the Fast Search error dialog appears.
    [Tags]             smoke    connection    fast_search    wifi
    [Teardown]         Turn Wifi On
    FOR    ${attempt}    IN RANGE    1    3
        Log    Fast Search execution attempt ${attempt}
        Select Device From Scan List               ${TARGET_DEVICE_ID}
        Click Connect Button For Device            ${TARGET_DEVICE_ID}
        Verify Connected Device UID                ${TARGET_DEVICE_ID}    ${FORMATTED_UID}
        Verify Fast Search Wifi Behavior And Click
        ${started}=    Handle Fast Search Response Dialog
        Exit For Loop If    ${started}
        Log To Console   Fast Search failed on attempt ${attempt}. Returning to Scan list to reconnect.    WARN
        Return To Scan List If On Details Screen
    END
    Should Be True    ${started}    msg=Fast Search failed after maximum retry attempts.




  
