#!/bin/bash
set -e
envsubst < /usr/local/tomcat/shared/classes/alfresco/web-extension/share-config-custom.xml.template \
          > /usr/local/tomcat/shared/classes/alfresco/web-extension/share-config-custom.xml
exec "$@"
