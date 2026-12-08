

- Create a file with name service-point-configuration.json. Has to be exact
- See the file in git in this folder as example to expose the y.1731 profile servicepoint.
- API Call to send it to CAT

curl --location --request PATCH 'https://<CNC IP or NAME>:30603/crosswork/cat/cat-fp-deployment-manager-service/v1/twophasecommitrunner/uploadCustomFiles' \
--header 'Authorization: Bearer <Bearer> \
--form 'customFiles=@"<path>/service-point-configuration.json"'
