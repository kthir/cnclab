

## Functions

function push_many_payloads() {

for payload in $*
do
    if [  -e $payload  ]
    then
        echo pushing payload file=$payload
        ./cwcurl.sh PATCH crosswork/proxy/nso/restconf/data ${payload}
    else
      echo payload file not found, file=\"$payload\"
    fi
done

}

## MAIN

echo "Sending to CWIP=${CWIP}"

./ncwlogin.sh


# create 2003 policies, tldp-vpws vcid=1002 and bind to 2003 policies
./cwcurl.sh PATCH crosswork/proxy/nso/restconf/data ../srte/sr-policy-1,11,2003-latency.json 
./cwcurl.sh PATCH crosswork/proxy/nso/restconf/data ../srte/sr-policy-11,1,2003-latency.json 

# y1731


./cwcurl.sh PATCH crosswork/proxy/nso/restconf/data ../y.1731-profiles/cnc7.Delay.json
./cwcurl.sh PATCH crosswork/proxy/nso/restconf/data ../y.1731-profiles/cnc7.test-loss.json


./cwcurl.sh PATCH crosswork/proxy/nso/restconf/data ../tldp-vpws/y1731+l2vpn-tldp-1002.json

# create rsvpte 3001 and tldp-vpws vcid=1001 and bind to rsvpte

./cwcurl.sh PATCH crosswork/proxy/nso/restconf/data ../rsvpte/mplste-4,5,3001.json 

./cwcurl.sh PATCH crosswork/proxy/nso/restconf/data ../tldp-vpws/y1731+rsvp-te+l2vpn-tldp-1003.json

# create odn, l3vpn-set-tag, l3vpn-prefix-list, l3vpn-policy, vpn-policy and then l3vpn


./cwcurl.sh PATCH crosswork/proxy/nso/restconf/data ../l3vpn/odn-template-low-latency-lowercase.json
./cwcurl.sh PATCH crosswork/proxy/nso/restconf/data ../l3vpn/l3vpn-policy-tag-set-201.json
./cwcurl.sh PATCH crosswork/proxy/nso/restconf/data ../l3vpn/l3vpn-policy-201-prefixes-color.json
./cwcurl.sh PATCH crosswork/proxy/nso/restconf/data ../l3vpn/l3vpn-policy-201.json
./cwcurl.sh PATCH crosswork/proxy/nso/restconf/data ../l3vpn/vpn-profile.l3vpn-vpn-201.json
./cwcurl.sh PATCH crosswork/proxy/nso/restconf/data ../l3vpn/l3vpn-vpn-201.json


# evpn-vpws w flexalgo 129

# Need to have this done first, this is bootstrap data for evpn

payloads="
../evpn-vpws/resourcepool-evi-id-pool.json
../evpn-vpws/resourcepool-evpn-source-target-id.json
../evpn-vpws/resourcepool-evpn-rt-pool.json
../evpn-vpws/cnc7.idpools.json
"

push_many_payloads $payloads


payloads="
../evpn-vpws/odn-template-flexalgo_top-lowercase.json
../evpn-vpws/cnc5.l2vpn-policy-4129-rd-set.json
../evpn-vpws/cnc5.l2vpn-policy-4129-set-community.json
../evpn-vpws/cnc5.l2vpn-policy-4129.json
../evpn-vpws/cnc5.vpn-profile.l2vpn-policy-4129.json
../evpn-vpws/cnc7.l2vpn-evpn-4129.json
"

push_many_payloads $payloads





payloads="
../evpn-vpws/odn-template-flexalgo_bottom-lowercase.json
../evpn-vpws/cnc5.l2vpn-policy-4130-rd-set.json
../evpn-vpws/cnc5.l2vpn-policy-4130-set-community.json
../evpn-vpws/cnc5.l2vpn-policy-4130.json
../evpn-vpws/cnc5.vpn-profile.l2vpn-policy-4130.json
../evpn-vpws/cnc7.l2vpn-evpn-4130.json
"
push_many_payloads $payloads

exit
