# freeipa-keycloak
 A Docker Compose configuration for FreeIPA and Keycloak in the same stack.

Note: This project is now ready for experimental use.

Use at your own risk — some features may be incomplete. Feedback and issues are welcome; please open an issue on the repository.

## FreeIPA Preparation
### Environment File
 Create a file named `.env` at the root of the checked out repo and populate it with the following variables defined:

```properties
MACVLAN_PARENT_INTERFACE=eth0.42

IPA_SERVER_IP=
IPA_ADMIN_PASSWORD=
IPA_DS_PASSWORD=
IPA_SERVER_HOSTNAME=ipa01.yourdomain.com
IPA_HOSTNAME=ipa.yourdomain.com
IPA_REALM=YOURDOMAIN.COM
IPA_DOMAIN=yourdomain.com
DEBUG_NO_EXIT=1
IPA_DATA_PATH=/container/directory/freeipa-keycloak/data

PG_DB=postgres
PG_HOST=postgres
PG_DB_USERNAME=postgres
PG_DB_PASSWORD=

KC_HOSTNAME=keycloak.yourdomain.com
KC_PG_DATABASE=keycloak
KC_PG_USERNAME=keycloak
KC_PG_PASSWORD=
KC_PG_SCHEMA=public
KC_HTTPS_KEYSTORE_FILE=$IPA_DATA_PATH/keycloak/keystore.jks
KC_HTTPS_KEYSTORE_PASSWORD=
KC_HTTPS_PORT=443
KC_HTTP_ENABLED=true

KEYCLOAK_ADMIN=admin
KEYCLOAK_ADMIN_PASSWORD=admin
```
## Acknowledgements
This work is derivitive of other repos and resources. Thanks to the authors of these resources:

- The Docker Compose configuration is based on: https://gitlab.tabobine.com/forks/grafana/-/blob/291df65ff8cdaa73dcfbfea200b657f3d4935070/devenv/docker/blocks/auth/freeipa/docker-compose.yaml

- The freeipa/freeipa-container repostitory provided the Dockerfile generation that was used for adding OpenSSH Server:
https://github.com/freeipa/freeipa-container
