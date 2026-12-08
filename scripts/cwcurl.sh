#!/bin/bash

help='
    '"$0"' <RESTVERB> <URI> ?file?

    RESTVERB is one of GET POST PATCH DEL PUT
    URI is the URL to which the REST call will be done and payload sent.
        Read below how to setup env with CW details such as ip/port/creds
    file is the file that will be sent in payload

Examples: 
    '"$0"' GET crosswork/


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

    Then run this command '"$0"' with options as below, 
    and it will pick up values from above env variables

    '"$0"' GET crosswork/proxy/nso/restconf/data/l3vpn:vpn/l3vpn=volvo?content=config
    '"$0"' GET crosswork/proxy/nso/restconf/data/ietf-l2vpn-ntw:l2vpn-ntw/vpn-services/vpn-service=l2vpn-tldp-1001
'

#echo -e "$help"

LOGFILE=/tmp/log.$(basename $0)
MARKER=$$

#cwlogin.sh should have been run from same current directory to update the token 
token="Bearer "$(cat ~/.${CWIP}.token)

CWHTTPENDPOINT="https://${CWIP}:${CWPORT}"

RESTVERB=$1
URI=$2
if  [ -n "$3" ]; then

    PAYLOADFILE=$3
    CONTENT="$(cat $PAYLOADFILE)"
else 
    CONTENT=""
fi

echo CONTENT=\"$CONTENT\"

echo LOGFILE=$LOGFILE MARKER=$MARKER
echo $(date) $MARKER  +++ >> $LOGFILE

echo RESTVERB=${RESTVERB}
echo URL="${CWHTTPENDPOINT}/${URI}"
CONTENT_TYPE="application/yang-data+json"

echo curl --insecure -X ${RESTVERB} \
  "${CWHTTPENDPOINT}/${URI}" \
  -H "Authorization: token" \
  -H 'Content-Type: '"${CONTENT_TYPE}" \
  -d "'"$CONTENT"'"


retTxt=$(curl -vv --insecure -X "${RESTVERB}" \
  "${CWHTTPENDPOINT}/${URI}" \
  -H "Authorization: $token" \
  -H 'Content-Type: '"${CONTENT_TYPE}"  \
  -d "$CONTENT"  2>> $LOGFILE )

echo retTxt="$retTxt"

exit
