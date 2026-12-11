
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


push_many_payloads $*
