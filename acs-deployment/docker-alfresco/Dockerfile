FROM alfresco/alfresco-content-repository-community:25.3.0

# Replace repo logo
COPY branding/app-logo-48.png /usr/local/tomcat/webapps/alfresco/images/logo/logo.png

# # Optional: adjust permissions
# RUN chown -R tomcat:tomcat /usr/local/tomcat/webapps/alfresco/images/logo/logo.png


# Replace repository favicon (ROOT)
COPY branding/favicon.ico /usr/local/tomcat/webapps/ROOT/favicon.ico

# Replace repository favicon inside /alfresco as well (optional)
COPY branding/favicon.ico /usr/local/tomcat/webapps/alfresco/favicon.ico

# Override Repository footer text
COPY branding/messages/webframework.properties /usr/local/tomcat/shared/classes/alfresco/messages/webframework.properties

COPY branding/messages/slingshot.properties /usr/local/tomcat/webapps/share/WEB-INF/classes/alfresco/messages/slingshot.properties



# Replace Alfresco landing page footer/logo
COPY branding/index.jsp /usr/local/tomcat/webapps/alfresco/index.jsp


RUN rm -rf /usr/local/tomcat/work/* /usr/local/tomcat/temp/*
