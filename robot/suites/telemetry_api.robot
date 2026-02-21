
*** Settings ***
Resource    ../resources/variables.robot
Resource    ../resources/keywords.robot

*** Test Cases ***
Telemetry History Endpoint
    Telemetry History Should Work    ${TELEMETRY_API_BASE}
