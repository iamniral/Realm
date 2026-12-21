*** Settings ***
Resource          ../../Config/Android_config.resource
Resource          ../../Resources/Android_keywords.resource
Library           OperatingSystem
Library           String

Test Setup        Start Realm Application
Test Teardown     Stop Realm Application

*** Variables ***
# Path where execution results will be recorded
${RESULTS_CSV}    ${CURDIR}/execution_results.csv

*** Test Cases ***
Verify User Can apply configuration profile sucssfully 
    [Documentation]    Apply configuration profiles from CSV one by one and track results
    [Tags]    smoke

    Open Settings Screen
    Unlock Developer Options By Tapping Version    tap_count=10
    Navigate And Select Testing Endpoint
    Enter Credentials    ${User1-Details}[username]   ${User1-Details}[password]
    Submit Login Form
    Sleep          150s
    Give The Permission  

    #Initialize the Results File with clean headers
    Create File       ${RESULTS_CSV}    Profile_Name,Status,Reason\n
    
    #Read the source profile list from profiles.csv
    ${csv_content}=    Get File    ${CURDIR}/profiles.csv
    @{lines}=          Split To Lines    ${csv_content}
    
    #Create scroll boundaries configuration once
    &{scroll_args}=    Create Dictionary    
    ...    left=${100}    
    ...    top=${200}    
    ...    width=${800}    
    ...    height=${1200}    
    ...    direction=down    
    ...    percent=${1.0}

    # --- CSV AUTOMATION ENGINE LOOP ---
    FOR    ${index}    ${line}    IN ENUMERATE    @{lines}
        IF    ${index} == 0    CONTINUE                     # Skip the 'Profile_Name' CSV column header row
        ${current_profile}=    Strip String    ${line}         
        IF    '${current_profile}' == '${EMPTY}'    CONTINUE   # Skip empty lines at the bottom of the CSV
        
        Log To Console    \n🚀 [STARTING CYCLE] Processing: ${current_profile}
        
        # Navigate to the config page layout for every fresh profile attempt
        Open Config Screen  
      
        # Execute the profile path within a safe block so a single failure won't halt remaining profiles
        ${status}    ${error_msg}=    Run Keyword And Ignore Error    Run Single Profile Execution Flow    ${current_profile}    ${scroll_args}
        
        # Save and export evaluation data into your results file
        IF    '${status}' == 'PASS'
            Log To Console    ✅ [SUCCESS] Applied: ${current_profile}
            Append To File    ${RESULTS_CSV}    ${current_profile},PASS,Successfully updated\n
        ELSE
            Log To Console    ❌ [FAILED] Profile: ${current_profile} | Reason: ${error_msg}
            Append To File    ${RESULTS_CSV}    ${current_profile},FAIL,${error_msg}\n
        END
        
        #Clean up step to ensure application returns to a known screen status
        Run Keyword And Ignore Error    Reset App UI State To Home Screen
    END
    # --- CSV AUTOMATION ENGINE END ---
