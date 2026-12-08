
## 
# set CWIP, USER PASS by doing the following
#
# source ~/.cwrc-<lab>
#


bash ../scripts/ncwlogin.sh

curl -k --location --request PATCH 'https://'${CWIP}':30603/crosswork/cat/cat-fp-deployment-manager-service/v1/twophasecommitrunner/uploadCustomFiles' \
--header 'Authorization: Bearer '$(cat ~/.${CWIP}.token) \
--form 'customFiles=@"./service-point-configuration.json"'
