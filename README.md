# freeipa-keycloak
 A Docker Compose configuration for FreeIPA and Keycloak in the same stack.

## FreeIPA Preparation
### Environment File
 Create a file named `.env` at the root of the checked out repo and populate it with the following variables defined:

```properties
IPA_SERVER_IP=
IPA_ADMIN_PASSWORD=
IPA_DS_PASSWORD=
IPA_SERVER_HOSTNAME=ipa.example.test
IPA_REALM=EXAMPLE.TEST
IPA_HOSTNAME=ipa.example.test
DEBUG_NO_EXIT=1
IPA_DATA_PATH=/path/to/data/directory
```
## Acknowledgements
This work is derivitive of other repos and resources. Thanks to the authors of these resources:

- The Docker Compose configuration is based on: https://gitlab.tabobine.com/forks/grafana/-/blob/291df65ff8cdaa73dcfbfea200b657f3d4935070/devenv/docker/blocks/auth/freeipa/docker-compose.yaml

- The freeipa/freeipa-container repostitory provided the Dockerfile generation that was used for adding OpenSSH Server:
https://github.com/freeipa/freeipa-container
