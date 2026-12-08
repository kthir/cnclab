#!/bin/bash

help='

    # First create a file to set these env variables like this.
    #
    # for dcloud save these entries in a file ~/.cwrc-dcloud

    CWIP=198.18.134.219
    CWPORT=30603
    CWUSER=admin
    CWPASS=<password>
    export CWIP CWPORT CWUSER CWPASS

    #Then do this to set these variables
    source ~/.cwrc-dcloud

    # for each cw environment create files like this with a different suffix
    # forex ~/.cwrc-mylab1 ~/.cwrc-mylab2 etc, make sure permissions is set 
    # only for you to be able to read as it has your cw creds.

'

echo -e "$help"

LOGFILE=/tmp/log.$(basename $0)
MARKER=$$


getcwtoken() {

    
    CWHTTPENDPOINT=https://${CWIP}:${CWPORT}
    CWHTTPENDPOINTESCAPED=$( echo -n "${CWHTTPENDPOINT}/app-dashboard" | jq -srR @uri )
    #CWHTTPENDPOINTESCAPED='https%3A%2F%2F'"${CWIP}"'%3A'"${CWPORT}"'%2Fapp-dashboard'

    URI="/crosswork/sso/v1/tickets"

ticket=$(curl  --insecure -X POST \
  "${CWHTTPENDPOINT}${URI}" \
  -H 'Accept: text/plain' \
  -H 'Cache-Control: no-cache' \
  -H 'Content-Type: application/x-www-form-urlencoded' \
  -H 'cache-control: no-cache' \
-d 'username='"${CWUSER}"'&password='"${CWPASS}" 2>> $LOGFILE)

echo ticket=$ticket

token=$(curl --insecure -X POST \
  "${CWHTTPENDPOINT}${URI}/${ticket}" \
  -H 'Accept: text/plain' \
  -H 'Cache-Control: no-cache' \
  -H 'Content-Type: application/x-www-form-urlencoded' \
  -H 'cache-control: no-cache' \
  -d 'service='"${CWHTTPENDPOINTESCAPED}" 2>> $LOGFILE)

#echo token=$token

}

if [[ -z "${CWIP}" ]]
then
    echo " ===== Did not get value for CWIP ========"

    echo -e $help
    exit
fi

getcwtoken

touch ~/.{CWIP}.token
chmod a-rx ~/.{CWIP}.token
echo $token > ~/.${CWIP}.token

exit


