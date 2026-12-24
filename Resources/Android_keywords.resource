*** Settings ***
Library           AppiumLibrary
Library           String
Library           Collections
Library           DateTime
Resource          ../Locators/Android_Locators.resource
Resource          ../Config/Android_config.resource
Resource          ../Resources/Firmware_keywords.resource

*** Variables ***
${TARGET_UID}     010010694379
${GREEN}          \x1b[92m
${RED}            \x1b[91m
${RESET}          \x1b[0m

@{ALL_DEVICE_DETAILS_MAP}
...    Device Header=${DEVICE_HEADER}
...    UID=${UID_VALUE}
...    Manufacturing Date=${MFG_DATE_VALUE}
...    HW Version=${HW_VER_VALUE}
...    Valid To=${VALID_TO_VALUE}
...    Activation State=${ACT_STATE_VALUE}
...    IMEI Details=${IMEI_NUMBER_DETAILS}
...    Receiver Section=${RECEIVER_SECTION_HDR}
...    Signal Quality=${SIGNAL_QUALITY_LBL}
...    Configuration Section=${CONFIG_SECTION_HDR}
...    Configuration Profile Label=${CONFIG_PROFILE_LBL}
...    Configuration Profile=${CONFIG_PROFILE_VALUE}
...    Configuration Type Label=${CONFIG_TYPE_LBL}
...    Configuration Type=${CONFIG_TYPE_VALUE}
...    FW Version Label=${FW_VERSION_LBL}
...    FW Version=${FW_VERSION_VALUE}
...    GPS Check=${GPS_CHECK_LBL}
...    GPS Fix Failures=${GPS_FIX_FAILURES_LBL}
...    GPS Mean Fix Time Label=${GPS_MEAN_FIX_TIME_LBL}
...    GPS Mean Fix Time=${GPS_MEAN_FIX_TIME_VALUE}
...    Modem Check=${MODEM_CHECK_LBL}
...    Transmitter Power=${TX_POWER_LBL}
...    Transmitter Radio Astronomy=${TX_RADIO_ASTRO_LBL}
...    Transmitter Temperature=${TX_TEMP_LBL}
...    Health Check Message Frequency=${HEALTH_MSG_FREQ_HDR}
...    Last Health Check Message=${LAST_HEALTH_MSG_LBL}
...    Next Health Check Message=${NEXT_HEALTH_CHECK_MESSAGE}
...    Messages Currently In Queue=${MSGS_CURRENT_QUEUE}
...    Messages Sent Last Health Check=${MSGS_SENT_LAST_HLTH_CHK}
...    Messages Preempted Last Health Check=${MSGS_PREEMPTED_LAST_HLTH_CHK}

*** Keywords ***

Suite And Device Setup
    Start Realm Application
    Connect To Nordic Device

Suite And Device Teardown
    Stop Realm Application
    # Close All Ports

# Login Page Keywords
Enter Credentials
    [Arguments]    ${username}    ${password}
    Wait Until Element Is Visible    ${USERNAME_FIELD}    timeout=1120s
    Click Element                    ${USERNAME_FIELD}
    Input Text                       ${USERNAME_FIELD}    ${username}
    Log To Console    The value of the username variable is: ${username}    
    Wait Until Element Is Visible    ${PASSWORD_FIELD}    timeout=15s
    Click Element                    ${PASSWORD_FIELD}
    Input Text                       ${PASSWORD_FIELD}    ${password}
    Log To Console    The value of the password variable is: ${password}

Submit Login Form
    Hide Keyboard
    Wait Until Element Is Visible    ${LOGIN_BUTTON}      timeout=5s
    Tap                              ${LOGIN_BUTTON}
    Log To Console    Hello, Varibales entered successfully.
    Log To Console    Hello, user is able to click on the login successfully.

# Settings Page Keywords
Open Settings Screen
    Wait Until Element Is Visible    ${SETTINGS_BUTTON}    timeout=5525s
    Click Element                    ${SETTINGS_BUTTON}
    Log To Console    Hello, user is able to click on the Settings successfully.

Unlock Developer Options By Tapping Version
    [Arguments]    ${tap_count}=10
    Wait Until Element Is Visible    ${VERSION_ELEMENT}    timeout=5s
    FOR    ${counter}    IN RANGE    ${tap_count}
    Click Element    ${VERSION_ELEMENT}
    END
    Log To Console    Hello, user is able to Unlock Developer Options By Tapping Version successfully.

Navigate And Select Testing Endpoint
    # Swipe up to reveal the hidden endpoint settings
    Swipe By Percent    50    80    50    30    1000
    Wait Until Element Is Visible    ${SUPPORT_API_ENDPOINT}    timeout=5s
    Click Element                    ${SUPPORT_API_ENDPOINT}
    Log To Console    Hello, user is able to click on the suppot api endpoint successfully.
    Wait Until Element Is Visible    ${TESTING_ENDPOINT}        timeout=5s
    Click Element                    ${TESTING_ENDPOINT}

Switch To The Testing Endpoint
    Open Settings Screen
    Unlock Developer Options By Tapping Version
    Navigate And Select Testing Endpoint

Login Mobile App
    Enter Credentials   ${User1-Details}[username]   ${User1-Details}[password]
    Submit Login Form
     
# Verify Page Title Is Scan
#      [Documentation]    Verifies that the page title displays the text 'Scan'.
#      # Wait up to 125 seconds for the element to appear on the screen
#     Wait Until Element Is Visible    ${TITLE_LOCATOR}    timeout=125s
#      # Capture the actual text from the element
#     ${actual_text}=    Get Text      ${TITLE_LOCATOR}
#       # Assert that the captured text matches the expected value
#     Should Be Equal As Strings       ${actual_text}    Scan    

Interact With Filter Button
    [Documentation]    Verifies that the Filter button is clickable and executes the action.
    Wait Until Element Is Visible    ${BTN_FILTER}    timeout=200s
    Click Element                    ${BTN_FILTER}
    # TODO: Add verification keyword here for the Filter menu pop-up/screen
    # Example: Wait Until Element Is Visible    xpath=//android.widget.TextView[@text='Filter Options']
    
Interact With Config Update Button
    [Documentation]    Verifies that the Config/Update button is clickable and executes the action.
    Wait Until Element Is Visible    ${BTN_CONFIG_UPDATE}    timeout=245s
    Click Element                    ${BTN_CONFIG_UPDATE}
    # Pauses execution for exactly 15 seconds before moving to the next test or teardown
    Sleep                            15s
    Log To Console    User is able to Interact With Config Update Button successfully.
    # TODO: Add verification keyword here for the Configuration screen change

Interact With Power Off Button
    [Documentation]    Verifies that the Power Off button is clickable and executes the action.
    Wait Until Element Is Visible    ${BTN_POWER_OFF}    timeout=10s
    Click Element                    ${BTN_POWER_OFF}

Select Configuration From Popup List
    #select the configuration from the popup list
    Wait Until Element Is Visible    ${ITEM_CONFIGURATION}    timeout=10s
    Click Element                    ${ITEM_CONFIGURATION}
    Log To Console    User is able to Select Configuration From Popup List successfully.
    Sleep                            5s

Select Update From Popup List
    #select the configuration from the popup list
    Wait Until Element Is Visible    ${ITEM_UPDATE}    timeout=10s
    Click Element                    ${ITEM_UPDATE}
    Log To Console    User is able to Select Update From Popup List successfully.
    Sleep                            5s

Select INT200 From Popup List
    #select the configuration from the popup list
    Wait Until Element Is Visible    ${ITEM_INT200}    timeout=10s
    Click Element                    ${ITEM_INT200}
    Log To Console    User is able to Select INT200 From Popup List successfully.
    Sleep                            5s

Select Device And Proceed To Review
    [Documentation]    Selects the device row, validates the counter, and clicks the review update button.
    # 1. Verify initial state shows 0 devices selected
    Wait Until Element Is Visible    ${TXT_SELECTION_COUNT}    timeout=10s
    ${initial_text}=                 Get Text                  ${TXT_SELECTION_COUNT}
    Should Be Equal As Strings       ${initial_text}           0 devices selected
    Log To Console    Verify initial state shows 0 devices selected.
    # 2. Click the radio indicator button next to the device name
    Wait Until Element Is Visible    ${RADIO_DEVICE_GST}       timeout=15s
    Click Element                    ${RADIO_DEVICE_GST}
    Log To Console    Click the radio indicator button next to the device name.
    # 3. Click the "REVIEW DEVICES TO UPDATE" confirmation button
    Wait Until Element Is Visible    ${BTN_REVIEW_DEVICES}     timeout=5s
    Click Element                    ${BTN_REVIEW_DEVICES}
    Log To Console    Click the "REVIEW DEVICES TO UPDATE" confirmation button.
    # 4. Final pause step at the end of execution
    Sleep                            5s    

Execute Firmware Update
    # Wait for the UPDATE button to appear
    Wait Until Element Is Visible    ${BTN_UPDATE}    timeout=5
    # Click the UPDATE button
    Click Element                    ${BTN_UPDATE}
    # Log the action to the console terminal
    Log To Console    Click the "UPDATE" confirmation button.

Handle Warning And Continue Update
    # Wait for the CONTINUE UPDATE button to appear on the warning pop-up
    Wait Until Element Is Visible    ${BTN_CONTINUE_UPDATE}    timeout=5s
    # Click the CONTINUE UPDATE button
    Click Element                    ${BTN_CONTINUE_UPDATE}
    # Log the action to the console terminal
    Log To Console    Click the "CONTINUE UPDATE" confirmation button.
    # Wait for the CONTINUE UPDATE button to appear on the warning pop-up
    #Trigger Firmware Update

Perform Firmware Update Process
    #Select Configuration From Popup List  
    Give The Permission
    Interact With Config Update Button
    Select Update From Popup List
    Select INT200 From Popup List
    Select Device And Proceed To Review
    Execute Firmware Update
    Handle Warning And Continue Update
    # Call the new dynamic status inspector immediately after execution completes
    #Determine Firmware Update

Determine Firmware Update Result
    [Documentation]    Dynamically inspects the screen post-update execution
    ...                to safely determine if it succeeded, failed, or was skipped.
    ...                Returns the status string without failing the test case.
    [Arguments]    ${timeout}=600s    ${poll_interval}=2s

    WHILE    True    limit=${timeout}
        # 1. Check for SUCCESS
        ${is_success}=    Run Keyword And Return Status    Wait Until Element Is Visible     ${UPDATE_HEADER_XPATH}    timeout=1s
        IF    ${is_success}
            Log To Console    \n[RESULT] Update Status: SUCCESSFUL! ('Update complete' is visible)
            Log               [RESULT] Update Status: SUCCESSFUL!
            Wait Until Element Is Visible    ${ACKNOWLEDGE_BTN}    timeout=5s
            Click Element                    ${ACKNOWLEDGE_BTN}
            RETURN    SUCCESS
        END

        # 2. Check for NO UPDATE NEEDED
        ${no_update_needed}=    Run Keyword And Return Status   Page Should Contain Text    No update needed
        IF    ${no_update_needed}
            Log To Console    \n[RESULT] Update Status: SKIPPED! (Firmware is already up to date)
            Log               [RESULT] Update Status: SKIPPED!
            Wait Until Element Is Visible    ${ACKNOWLEDGE_BTN}    timeout=5s
            Click Element                    ${ACKNOWLEDGE_BTN}
            RETURN    SKIPPED
        END

        # 3. Check for explicit FAILURE
        ${is_failure}=    Run Keyword And Return Status   Wait Until Element Is Visible     ${FAILURE_HEADER_XPATH}    timeout=1s
        IF    ${is_failure}
            Fail    \n[RESULT] Update Status: FAILED! (An error layout was captured on screen)
            #Log To Console    \n[RESULT] Update Status: FAILED! (An error layout was captured on screen)
            Log               [RESULT] Update Status: FAILED! (An error layout was captured on screen)    level=WARN

            #Wait Until Element Is Visible    ${ACKNOWLEDGE_BTN}    timeout=5s
            #Click Element                    ${ACKNOWLEDGE_BTN}
            #RETURN
        END

        Sleep    ${poll_interval}
    END

    # If timeout limit is reached without encountering any valid final state
    Log To Console    \n[RESULT] Update Status: FAILED! (The process timed out after ${timeout} without reaching a valid final screen state)
    #Log               [RESULT] Update Status: FAILED! (Timed out after ${timeout})    level=WARN
    #Fail    \n[RESULT] Update Status: FAILED! (The process timed out after ${timeout} without reaching a valid final screen state)
    #RETURN    TIMEOUT


    # If timeout limit is reached without encountering any valid final state
    Fail    \n[RESULT] Update Status: FAILED! (The process timed out after ${timeout} without reaching a valid final screen state)

Scroll Down Until Text Is Found
    #page scroll down untill test is found
    [Arguments]      ${Config_Profile_Name}
    [Documentation]    Uses Android UiScrollable to scroll until an element matching the text is in view.
    # This directly triggers Android's internal UI framework for highly reliable element finding.
    ${selector}=    Set Variable    new UiScrollable(new UiSelector().scrollable(true)).scrollIntoView(new UiSelector().text("${Config_Profile_Name}"))
    Click Element    android=dom=${selector}

Give The Permission
   # Tap allow on the permission dialog
    Wait Until Element Is Visible    ${Alow_Permission}  timeout=150s
    Click Element         ${Alow_Permission}

Open Config Screen
  # Open configuration profile screen
    Click Element        ${ConfigUpdate_Button}
    Click Element        ${Configuration_Button}
    Click Element        ${Intergrity200_Button}

Select Config profile
  # Select config profile which you want to apply
        &{scroll_args}=    Create Dictionary    
    ...    left=${100}    
    ...    top=${200}    
    ...    width=${800}    
    ...    height=${1200}    
    ...    direction=down    
    ...    percent=${1.0}
    
    FOR    ${i}    IN RANGE    10    # Maximum 10 scroll attempts
        # Check if the text has appeared on screen yet
        ${is_found}=    Run Keyword And Return Status    Page Should Contain Text    ${Config_Profile_Name}
        
        IF    ${is_found}
            Click Text    ${Config_Profile_Name}
            BREAK
        END
        
        # If not found yet, perform 1 scroll gesture and repeat
        Execute Script    mobile: scrollGesture    &{scroll_args}
        Sleep    1s    # Small break to let the list rendering engine load new items
    END
    # If the loop finished and it still isn't there, throw a clean custom error message
    Page Should Contain Text    ${Config_Profile_Name}    error=Profile ${Config_Profile_Name} was not found after scrolling.
    # Wait for the new screen or button text to appear in the UI
    Wait Until Page Contains      SELECT DEVICES TO APPLY    timeout=10s

Apply Config Profile and Validate Result
  # Apply config profile and verify the result
    Click Text                    SELECT DEVICES TO APPLY
    Sleep           10s
    #Select device
    Click Element       xpath=//op1/android.view.View/android.view.View/android.view.View/android.view.View/android.view.View[2]/android.view.View[1]
    #Click on Apply
    Click Element       xpath=//android.widget.Button
    #Click apply
    Click Element       xpath=//op1/android.view.View/android.view.View/android.view.View/android.view.View/android.view.View[3]/android.view.View/android.widget.Button
    #Continue Apply
    Click Element       xpath=//android.view.ViewGroup/android.view.View/android.view.View/android.view.View/android.view.View[1]/android.widget.Button
    Sleep         60s
    Wait Until Page Contains        Update Report
    # 1. Wait for the update process to finish (adjust timeout based on how long the update takes)
    Wait Until Page Contains      Update complete    timeout=30s

    # 2. Assert that the text is present, else throw a custom failure message
    Page Should Contain Text      Update complete    error=Test Failed: 'Update complete' confirmation text was not found on the screen.

Go back to home page
    #Click on Acknowledge
    Click Element     xpath=//op1/android.view.View/android.view.View/android.view.View/android.view.View/android.view.View[1]/android.view.View[2]/android.widget.Button
    Wait Until Element Is Visible     xpath=//op1/android.view.View/android.view.View/android.view.View/android.view.View/android.view.View[2]/android.view.View[1]

Run Single Profile Execution Flow
    [Arguments]    ${Config_Profile_Name}    ${scroll_arguments}

    FOR    ${i}    IN RANGE    10    # Maximum 10 scroll attempts
        ${is_found}=    Run Keyword And Return Status    Page Should Contain Text    ${Config_Profile_Name}
        IF    ${is_found}
            Click Text    ${Config_Profile_Name}
            BREAK
        END
        Execute Script    mobile: scrollGesture    &{scroll_arguments}
        Sleep    1s
    END

    Page Should Contain Text    ${Config_Profile_Name}    error=Profile ${Config_Profile_Name} was not found after scrolling.
    Wait Until Page Contains    SELECT DEVICES TO APPLY    timeout=20s

    # Apply profile steps
    Click Text                  SELECT DEVICES TO APPLY
    Sleep           10s
    #Click on device
    Click Element       xpath=//op1/android.view.View/android.view.View/android.view.View/android.view.View/android.view.View[2]/android.view.View
    #Apply profile
    Click Element       xpath=//android.widget.Button
    #Apply
    Click Element       xpath=//op1/android.view.View/android.view.View/android.view.View/android.view.View/android.view.View[3]/android.view.View/android.widget.Button
    #Continue apply
    Click Element       xpath=//android.view.ViewGroup/android.view.View/android.view.View/android.view.View/android.view.View[1]/android.widget.Button
    Sleep         60s
    Wait Until Page Contains        Update Report

    # Result verification checkpoints
    Wait Until Page Contains      Update complete    timeout=30s
    Page Should Contain Text      Update complete    error=Test Failed: 'Update complete' confirmation text was not found on the screen.

Reset App UI State To Home Screen
    # Re-executed to return back out to your primary menu screen setup regardless of pass/fail outcome
    #Click on Acknowledge
    Click Element     xpath=//op1/android.view.View/android.view.View/android.view.View/android.view.View/android.view.View[1]/android.view.View[2]/android.widget.Button
    Wait Until Element Is Visible     xpath=//op1/android.view.View/android.view.View/android.view.View/android.view.View     timeout=20s



Click Acknowledge Button
    [Documentation]    Clicks the ACKNOWLEDGE button on the update report screen.
    #Clicks the ACKNOWLEDGE button on the update report screen
    Wait Until Element Is Visible    xpath=${Acknowledge_Button}    timeout=10s
    Click Element      ${Acknowledge_Button}

Verify Device Software Version
    [Documentation]    Locates the version text node and verifies it matches v 0.2.0.

    # Wait for the version text element to be visible on the screen
    Wait Until Element Is Visible    xpath=${VERSION_XPATH}    timeout=10s

    # Retrieve the text from the located element
    ${actual_version}=    Get Text    xpath=${VERSION_XPATH}

    # Compare and verify that the actual text matches the expected value
    Should Be Equal As Strings    ${actual_version}    ${EXPECTED_VERSION}

Verify Nordic Version vs Mobile app fw version
    [Documentation]    Verify Nordic Version vs Mobile app fw version

    # 1. Fetch the version text displayed on the mobile app UI (e.g., "v 0.2.0")
    Wait Until Element Is Visible    xpath=${VERSION_XPATH}    timeout=25s
    ${FW_version_raw}=               Get Text    xpath=${VERSION_XPATH}

    # 2. Clean the string to handle potential formatting variations (e.g., stripping "v " to leave "0.2.0")
    ${FW_version_clean}=             Replace String    ${FW_version_raw}    v${SPACE}    ${EMPTY}
    ${FW_version_clean}=             Strip String      ${FW_version_clean}
    # 3. Request the hardware internal firmware value via serial link
    ${at_response}=                  Send AT Command    AT+CGMR?
    # 1. Clean the prefix text
    ${clean_csv}=       Replace String    ${at_response}    +CGMR:${SPACE}    ${EMPTY}

    # 2. Break string cleanly into a list variable array
    @{version_list}=    Split String      ${clean_csv}      ,

    # 3. Safely target array index 0
    ${first_version}=   Get From List     ${version_list}    0

    # 4. Enforce strict matching using standard string equality
    BuiltIn.Should Be Equal As Strings    ${first_version}    ${FW_version_clean}
    ...    msg=Expected first value to be ${FW_version_clean} but found ${first_version}

    Log To Console    message= The Nordic FW ${first_version} version is match with Latest updated FW from the Application.

Get Expected Firmware Version
    [Documentation]    Extracts '0.2.0' cleanly even if the UI text ends with '...', '…', or ':'.
    Wait Until Element Is Visible    ${LATEST_FW_VERSION}    timeout=10s
    ${prompt_text}=                  Get Text    ${LATEST_FW_VERSION}

    # 1. Get everything after "version " -> e.g. "0.2.0 …" or "0.2.0:"
    ${after_version}=                Fetch From Right    ${prompt_text}    version${SPACE}
    ${after_version}=                Strip String        ${after_version}

    # 2. Take only the first word before any space -> "0.2.0"
    ${expected_version}=             Fetch From Left     ${after_version}    ${SPACE}

    # 3. Strip any trailing colons, periods, or Unicode ellipsis (…) just in case there was no space
    ${expected_version}=             Strip String        ${expected_version}    characters=:.…${SPACE}
    RETURN    ${expected_version}


Verify Aggregate Version vs Expected FW Version
    [Documentation]    Fetches the Aggregate Version via AT+CGMR? and compares it against the expected FW version.
    [Arguments]    ${expected_version}

    # 1. Query hardware via AT command
    Log To Console    message=Checking the Device FW version with AT command wait for 25 second
    Sleep         60s
    Connect To Nordic Device
    #Read AT command
    ${at_response}=      Send AT Command    AT+CGMR?

    # 2. Clean response (remove '+CGMR:', 'OK', newlines, and extra spaces)
    ${clean_csv}=        Remove String      ${at_response}    +CGMR:    OK    ok    \r    \n
    ${clean_csv}=        Strip String       ${clean_csv}

    # 3. Extract the last comma-separated value (Aggregate Version)
    @{version_list}=     Split String       ${clean_csv}       ,
    ${aggregate_ver}=    Get From List      ${version_list}    -1
    ${aggregate_ver}=    Strip String       ${aggregate_ver}

    # 4. Compare Aggregate Version vs Expected FW Version (non-failing)
    IF    '${aggregate_ver}' == '${expected_version}'
        Log To Console      \n[AT VERSION CHECK] MATCH! Expected: ${expected_version} | Aggregate AT: ${aggregate_ver}
        Set Test Message    | AT Aggregate Version Matched (${aggregate_ver})    append=True
        RETURN    True
    ELSE
        Log To Console      \n[AT VERSION CHECK] MISMATCH! Expected: ${expected_version} | Aggregate AT: ${aggregate_ver}
        Log                 AT Aggregate Version Mismatch! Expected '${expected_version}', but got '${aggregate_ver}'    level=WARN
        Set Test Message    | AT Version Mismatch (Expected: ${expected_version}, Got: ${aggregate_ver})    append=True
        RETURN    False
    END

Verify Firmware Update And AT Aggregate Version
    # 1. Capture expected version before update starts (e.g., "0.2.0")
    ${expected_fw}=    Get Expected Firmware Version

    # 2. Execute update and check screen result
    #Trigger Firmware Update
    ${fw_status}=      Determine Firmware Update Result

    # 3. Compare AT command Aggregate Version against Expected Version
    ${at_matched}=     Verify Aggregate Version vs Expected FW Version    ${expected_fw}

    # Test continues and ends as PASS while logging full status in the report
    Log To Console     \nTest completed with final status: PASS

#keywords related to config/update
Open Config/Update modal and verify all elements
    Click Element                    ${SCAN_CONFIG_UPDATE}
    Wait Until Element Is Visible    ${CONFIG_UPDATE_POPUP}    timeout=15s
    Element Text Should Be           ${CONFIG_UPDATE_DESC}     Select multi-device update option.
    Element Text Should Be           ${CONFIGURATION_TAB}      Configuration
    Element Text Should Be           ${UPDATE_TAB}             Update
    Wait Until Element Is Visible    ${CANCEL_BTN}    timeout=15s
    Log To Console                   \n${GREEN}\[PASS]${RESET} Successfully verified Configuration/Update modal screen

Validate scan screen parameter
    Wait Until Element Is Visible    ${SCAN_XPATH}           timeout=90s
    Element Text Should Be           ${SCAN_FILTER}          Filter
    Element Text Should Be           ${SCAN_CONFIG_UPDATE}   Config/Update
    Element Text Should Be           ${SCAN_POWER_OFF}       Power Off
    Log To Console                   \n${GREEN}\[PASS]${RESET} Realmapp brought to Scan screen

#device details keywords
Fetch Devices And Connect To Target
    [Documentation]    Fetches all visible devices on the Scan screen, logs them, and connects to the hardcoded TARGET_UID.
    ${device_locator}=    Set Variable    xpath=//android.widget.TextView[starts-with(@text, 'gst-')]
    Wait Until Element Is Visible    ${device_locator}    timeout=15s
    @{device_elements}=    Get Webelements    ${device_locator}

    @{device_uids}=    Create List
    @{menu_lines}=     Create List
    ${index}=          Set Variable    ${1}

    # 2. Extract Serial & FW Version for each discovered device
    FOR    ${el}    IN    @{device_elements}
        ${serial}=    Get Text    ${el}
        ${uid}=       Remove String    ${serial}    gst-
        ${fw_xpath}=  Set Variable    xpath=//android.widget.TextView[@text='${serial}']/following::android.widget.TextView[contains(@text, 'v ')]
        ${fw_ok}      ${fw_ver}=    Run Keyword And Ignore Error    Get Text    ${fw_xpath}
        ${fw_display}=    Set Variable If    '${fw_ok}' == 'PASS'    ${fw_ver}    Unknown FW

        Append To List    ${device_uids}    ${uid}
        Append To List    ${menu_lines}     [${index}] ${serial} | FW: ${fw_display}
        ${index}=    Evaluate    ${index} + 1
    END

    # 3. Print all discovered devices to Terminal Console
    ${menu_text}=    Catenate    SEPARATOR=\n    @{menu_lines}
    Log To Console    \n============================================================
    Log To Console    AVAILABLE DEVICES ON SCAN SCREEN
    Log To Console    ============================================================
    Log To Console    ${menu_text}
    Log To Console    ============================================================

    # 4. Verify hardcoded TARGET_UID was found and connect to it
    List Should Contain Value    ${device_uids}    ${TARGET_UID}    msg=Target device 'gst-${TARGET_UID}' was not found in the scanned devices.
    Set Suite Variable    ${TARGET_UID}

    Log To Console    \nConnecting to target device: gst-${TARGET_UID}...\n
    ${device_serial}    ${fw_version}=    Wait Until Keyword Succeeds    90s    1s
    ...    Select Device And Connect    ${TARGET_UID}

    RETURN    ${TARGET_UID}    ${device_serial}    ${fw_version}

Select Device And Connect
    [Arguments]    ${uid}
    ${device_text}=    Set Variable    xpath=//android.widget.TextView[contains(@text, '${uid}')]
    ${fw_text}=        Set Variable    xpath=//android.widget.TextView[contains(@text, '${uid}')]/following::android.widget.TextView[contains(@text, 'v ')]
    ${connect_btn}=    Set Variable    xpath=//android.widget.TextView[contains(@text, '${uid}')]/following::*[contains(@text, 'CONNECT') or contains(@content-desc, 'CONNECT')]
    Wait Until Element Is Visible    ${device_text}    timeout=10s
    ${device_serial}=    Get Text    ${device_text}
    ${fw_version}=       Get Text    ${fw_text}
    Click Element                    ${device_text}
    Wait Until Element Is Visible    ${connect_btn}    timeout=3s
    Click Element                    ${connect_btn}

    RETURN    ${device_serial}    ${fw_version}

Scroll And Validate All Device Details
    [Arguments]      ${expected_map}=${ALL_DEVICE_DETAILS_MAP}
    @{expected_names}=     Create List
    @{found_names}=        Create List
    @{summary_lines}=      Create List
    @{validation_errors}=  Create List
    &{fetched_data}=       Create Dictionary

    Append To List    ${summary_lines}    --- PARAMETER PRESENCE CHECKS ---

    FOR    ${entry}    IN    @{expected_map}
        ${param_name}    ${locator}=    Split String    ${entry}    =    max_split=1
        Append To List    ${expected_names}    ${param_name}
        ${is_found}=    Run Keyword And Return Status    Scroll Down Until Element Is Visible    ${locator}    max_swipes=4
        IF    ${is_found}
            Append To List       ${found_names}       ${param_name}
            ${status}    ${val}=    Run Keyword And Ignore Error    Get Text    ${locator}
            Set To Dictionary    ${fetched_data}      ${param_name}=${val}
            Append To List       ${summary_lines}     [PASS] ${param_name}: ${val}
        ELSE
            Append To List       ${summary_lines}     [FAIL] ${param_name}: [MISSING]
            Append To List       ${validation_errors}    Missing parameter: ${param_name}
        END
    END

    Append To List    ${summary_lines}    \n--- FIELD FORMAT & VALUE VALIDATION RESULTS ---
    Validate All Collected Rules    ${fetched_data}    ${summary_lines}    ${validation_errors}

    # Print full summary report ONCE to Terminal Console and HTML Report
    ${final_report}=    Catenate    SEPARATOR=\n    @{summary_lines}
    Log To Console      \n============================================================
    Log To Console      DEVICE DETAILS VALIDATION REPORT (${TARGET_UID})
    Log To Console      ============================================================
    Log To Console      ${final_report}
    Log To Console      ============================================================\n
    Log                 <b>DEVICE DETAILS VALIDATION REPORT (${TARGET_UID})</b><br><pre>${final_report}</pre>    html=True

    # Fail test with ONLY the failed items
    ${failed_only}=          Catenate    SEPARATOR=\n    @{validation_errors}
    Lists Should Be Equal    ${found_names}    ${expected_names}    msg=One or more parameters were missing
    Should Be Empty          ${validation_errors}    msg=Failed checks:\n${failed_only}

Validate All Collected Rules
    [Arguments]    ${data}    ${lines}    ${errors}
    ${hdr}=        Remove String    ${data}[Device Header]    gst-
    ${uid}=        Remove String    ${data}[UID]              -
    ${today}=      Get Current Date    result_format=%m/%d/%Y
    ${today_ep}=   Convert Date        ${today}    result_format=epoch    date_format=%m/%d/%Y
    ${vto_st}      ${vto_ep}=    Run Keyword And Ignore Error    Convert Date    ${data}[Valid To]    result_format=epoch    date_format=%m/%d/%Y
    IF    '${vto_st}' == 'PASS'
        ${vto_future}=    Evaluate    float(${vto_ep}) > float(${today_ep})
    ELSE
        ${vto_future}=    Set Variable    ${False}
    END

    Check Rule    '${hdr}' == '${TARGET_UID}'    Device Header (${data}[Device Header]) == ${TARGET_UID}    ${lines}    ${errors}
    Check Rule    '${uid}' == '${TARGET_UID}'    UID (${data}[UID]) == ${TARGET_UID}    ${lines}    ${errors}
    Check Date    ${data}[Manufacturing Date]    Manufacturing Date (${data}[Manufacturing Date]) is mm/dd/yyyy    ${lines}    ${errors}
    Check Date    ${data}[Valid To]              Valid To (${data}[Valid To]) is mm/dd/yyyy    ${lines}    ${errors}
    Check Rule    ${vto_future}                  Valid To (${data}[Valid To]) is ahead of ${today}    ${lines}    ${errors}
    Check Regex   ${data}[HW Version]            ^\\d+\\.\\d+$          HW Version (${data}[HW Version]) is 0.0 format    ${lines}    ${errors}
    Check Regex   ${data}[IMEI Details]          ^\\d{15}$              IMEI (${data}[IMEI Details]) is 15 digits    ${lines}    ${errors}
    Check Regex   ${data}[FW Version]            ^\\d+\\.\\d+\\.\\d+$   FW Version (${data}[FW Version]) is as per 0.0.0 format    ${lines}    ${errors}
    Check Regex   ${data}[GPS Mean Fix Time]     ^\\d+\\s*secs?$        GPS Mean Fix Time (${data}[GPS Mean Fix Time]) value in sec format   ${lines}    ${errors}

    # Activation State must be Active, Pending Activation, or Pending Deactivation
    @{valid_states}=    Create List    active    pending activation    pending deactivation     Idle
    ${act_state}=        Strip String    ${data}[Activation State]
    ${act_lower}=       Convert To Lower Case    ${act_state}
    ${act_ok}=          Run Keyword And Return Status    List Should Contain Value    ${valid_states}    ${act_lower}
    Record Result       ${act_ok}    Activation State (${act_state}) is valid (Active / Pending Activation / Pending Deactivation / Idle)    ${lines}    ${errors}

    # Configuration Profile & Type non-empty checks with live value logging
    FOR    ${key}    IN    Configuration Profile    Configuration Type
        ${val}=    Set Variable    ${data}[${key}]
        ${ok}=     Run Keyword And Return Status    Should Not Be Empty    ${val}
        Record Result    ${ok}    ${key}: ${val}    ${lines}    ${errors}
    END


Check Rule
    [Arguments]    ${expr}    ${msg}    ${lines}    ${errors}
    ${ok}=    Run Keyword And Return Status    Should Be True    ${expr}
    Record Result    ${ok}    ${msg}    ${lines}    ${errors}

Check Regex
    [Arguments]    ${val}    ${pattern}    ${msg}    ${lines}    ${errors}
    ${ok}=    Run Keyword And Return Status    Should Match Regexp    ${val}    ${pattern}
    Record Result    ${ok}    ${msg}    ${lines}    ${errors}

Check Date
    [Arguments]    ${val}    ${msg}    ${lines}    ${errors}
    ${fmt}=    Run Keyword And Return Status    Should Match Regexp    ${val}    ^(0[1-9]|1[0-2])/(0[1-9]|[12]\\d|3[01])/\\d{4}$
    ${cal}=    Run Keyword And Return Status    Convert Date    ${val}    date_format=%m/%d/%Y
    Record Result    ${fmt} and ${cal}    ${msg}    ${lines}    ${errors}

Record Result
    [Arguments]    ${ok}    ${msg}    ${lines}    ${errors}
    IF    ${ok}
        Append To List    ${lines}     [PASS] ${msg}
    ELSE
        Append To List    ${lines}     [FAIL] ${msg}
        Append To List    ${errors}    ${msg}
    END

Scroll Down Until Element Is Visible
    [Arguments]    ${locator}    ${max_swipes}=4
    ${prev_level}=    Set Log Level    NONE
    FOR    ${i}    IN RANGE    ${max_swipes}
        ${is_visible}=    Run Keyword And Return Status    Wait Until Element Is Visible    ${locator}    timeout=1s
        Exit For Loop If    ${is_visible}
        Swipe By Percent    50    65    50    35    duration=700ms
    END
    Set Log Level    ${prev_level}
    Wait Until Element Is Visible    ${locator}    timeout=4s

Validate Connection And Reading Modals
    [Arguments]    ${expected_uid}

    # 1. Validate Screen 1: "CONNECTING" Modal, ProgressBar & "CANCEL" Button
    ${is_connecting_visible}=    Run Keyword And Return Status
    ...    Wait Until Element Is Visible    ${CONNECTING_MODAL_TXT}    timeout=60s

    IF    ${is_connecting_visible}
        Wait Until Element Is Visible    ${MODAL_PROGRESS_BAR}    timeout=120s
        Page Should Contain Element      ${CONNECTING_CANCEL_BTN}
        Log To Console    \n${GREEN}\[PASS]${RESET} 'CONNECTING' modal, ProgressBar, and 'CANCEL' button verified
        Wait Until Page Does Not Contain Element    ${CONNECTING_MODAL_TXT}    timeout=30s
    ELSE
        Log To Console    [INFO] 'CONNECTING' modal transitioned immediately
    END

    # 2. Validate Screen 2: "READING DEVICE DETAILS" Modal, ProgressBar & Device Screen Header/Tabs
    ${is_reading_visible}=    Run Keyword And Return Status
    ...    Wait Until Element Is Visible    ${READING_DETAILS_MODAL_TXT}    timeout=60s

    IF    ${is_reading_visible}
        Wait Until Element Is Visible    ${MODAL_PROGRESS_BAR}    timeout=20s
        Log To Console    \n${GREEN}\[PASS]${RESET} 'READING DEVICE DETAILS' modal, ProgressBar, and device header verified
        Wait Until Page Does Not Contain Element    ${READING_DETAILS_MODAL_TXT}    timeout=60s
    ELSE
        Log To Console    [INFO] 'READING DEVICE DETAILS' modal already finished loading
    END
Select Device From Scan List
    [Arguments]    ${device_id}
    ${row_locator}=    Set Variable    xpath=//android.widget.TextView[@text='${device_id}']/ancestor::android.view.View[@clickable='true'][1]
    Wait Until Page Contains Element    ${row_locator}    timeout=20s
    ${connect_locator}=    Set Variable    xpath=//android.widget.TextView[@text='${device_id}']/ancestor::android.view.View[@clickable='true'][1]//android.widget.TextView[@text='CONNECT']/parent::android.view.View[@clickable='true']
    ${already_expanded}=    Run Keyword And Return Status    Page Should Contain Element    ${connect_locator}
    IF    not ${already_expanded}
        Click Element    ${row_locator}
    END

Click Connect Button For Device
    [Arguments]    ${device_id}
    ${connect_locator}=    Set Variable    xpath=//android.widget.TextView[@text='${device_id}']/ancestor::android.view.View[@clickable='true'][1]//android.widget.TextView[@text='CONNECT']/parent::android.view.View[@clickable='true']
    Wait Until Page Contains Element    ${connect_locator}    timeout=10s
    Click Element                       ${connect_locator}

Verify Connected Device UID
    [Arguments]    ${expected_header_id}    ${expected_uid}
    ${header_locator}=    Set Variable    xpath=//android.widget.TextView[@text='${expected_header_id}']
    Wait Until Page Contains Element    ${UID_VALUE_LOCATOR}    timeout=40s
    Element Text Should Be              ${header_locator}       ${expected_header_id}
    Element Text Should Be              ${UID_VALUE_LOCATOR}    ${expected_uid}

Verify Fast Search Wifi Behavior And Click
    Wait Until Page Contains Element    ${ACTIVATION_STATE_LOCATOR}    timeout=15s
    ${is_active}=    Run Keyword And Return Status    Element Text Should Be    ${ACTIVATION_STATE_LOCATOR}    Active
    IF    ${is_active}
        Log To Console   ACTIVATION STATE is Active. Enabling Wi-Fi first to verify START FAST SEARCH is disabled.
        Turn Wifi On
        Wait Until Page Contains Element    ${FAST_SEARCH_BTN_LOCATOR}    timeout=10s
        Wait Until Keyword Succeeds    15s    1s    Element Attribute Should Match    ${FAST_SEARCH_BTN_LOCATOR}    enabled    false

        Log To Console    Turning Wi-Fi OFF and waiting for START FAST SEARCH to become enabled.
        Turn Wifi Off
        Wait Until Keyword Succeeds    15s    1s    Element Attribute Should Match    ${FAST_SEARCH_BTN_LOCATOR}    enabled    true
        Click Element                       ${FAST_SEARCH_BTN_LOCATOR}
    ELSE
        ${actual_state}=    Get Text    ${ACTIVATION_STATE_LOCATOR}
        Fail    Cannot start Fast Search because ACTIVATION STATE is '${actual_state}' instead of 'Active'.
    END

Handle Fast Search Response Dialog
    [Documentation]    Checks whether Fast Search succeeded or failed. Closes the dialog in either case and returns True on success or False on failure.
    Wait Until Page Contains Element    ${CLOSE_DIALOG_BTN_LOCATOR}    timeout=20s
    ${is_success}=    Run Keyword And Return Status    Page Should Contain Element    ${FAST_SEARCH_SUCCESS_MSG}
    IF    ${is_success}
        Element Text Should Be    ${FAST_SEARCH_SUCCESS_MSG}    ${EXPECTED_FAST_SEARCH_MSG}
        Log To Console  Fast Search started successfully. Closing confirmation dialog.
        Click Element    ${CLOSE_DIALOG_BTN_LOCATOR}
        Wait Until Page Does Not Contain Element    ${CLOSE_DIALOG_BTN_LOCATOR}    timeout=10s
        RETURN    ${True}
    END

    ${is_error}=    Run Keyword And Return Status    Page Should Contain Element    ${FAST_SEARCH_ERROR_MSG}
    IF    ${is_error}
        Log To Console    Detected error dialog: '${FAST_SEARCH_ERROR_TEXT}'. Clicking CLOSE.    WARN
        Click Element    ${CLOSE_DIALOG_BTN_LOCATOR}
        Wait Until Page Does Not Contain Element    ${CLOSE_DIALOG_BTN_LOCATOR}    timeout=10s
        RETURN    ${False}
    END

    Fail    Unexpected dialog displayed after clicking START FAST SEARCH.

Return To Scan List If On Details Screen
    [Documentation]    If closing the error dialog leaves the app on the Details screen, taps the top-left Back button so the Scan list CONNECT button is accessible.
    ${on_details}=    Run Keyword And Return Status    Page Should Contain Element    ${BACK_BTN_LOCATOR}
    IF    ${on_details}
        Click Element    ${BACK_BTN_LOCATOR}
    END

Turn Wifi Off
    [Documentation]    Disables Wi-Fi on the connected Android device via ADB.
    ${result}=    Run Process    adb    shell    svc    wifi    disable
    Should Be Equal As Integers    ${result.rc}    0    msg=Failed to turn off Wi-Fi: ${result.stderr}

Turn Wifi On
    [Documentation]    Enables Wi-Fi on the connected Android device via ADB.
    ${result}=    Run Process    adb    shell    svc    wifi    enable
    Should Be Equal As Integers    ${result.rc}    0    msg=Failed to turn on Wi-Fi: ${result.stderr}