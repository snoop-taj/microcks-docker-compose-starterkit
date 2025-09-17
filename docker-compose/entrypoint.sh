#!/bin/bash
set -e

#microcks-cli import '/third-parties/async-api-contract/account-service-asyncapi-1.1.0.yaml:true' \
#  --microcksURL=http://microcks:8080/api  \
#  --keycloakClientId=microcks-serviceaccount --keycloakClientSecret=ab54d329-e435-41ae-a900-ec6b3fe15c54


echo "Imported files to test"

echo "Run test"

microcks-cli test 'API Todo:0.0.1' http://jsonplaceholder.typicode.com OPEN_API_SCHEMA \
        --microcksURL=http://microcks:8080/api --waitFor=15sec \
        --keycloakClientId=microcks-serviceaccount --keycloakClientSecret=ab54d329-e435-41ae-a900-ec6b3fe15c54


sleep 5s

echo "Run async test"

microcks-cli test 'Account Service:1.2.0' amqp1://activemq:61616/t/AccountService-1.2.0-user/signedup ASYNC_API_SCHEMA \
        --secretName=activemq --microcksURL=http://microcks:8080/api --waitFor=15sec \
        --keycloakClientId=microcks-serviceaccount --keycloakClientSecret=ab54d329-e435-41ae-a900-ec6b3fe15c54
