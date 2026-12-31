*** Settings ***
Resource          ../../Config/Android_config.resource
Resource          ../../Resources/Android_keywords.resource
Suite Setup       Suite And Device Setup
Suite Teardown    Suite And Device Teardown
#Test Setup        Ensure Active Appium Session