FROM alfresco/alfresco-share:25.3.0

COPY branding/themes/ /usr/local/tomcat/webapps/share/themes/
COPY branding/favicon.ico /usr/local/tomcat/webapps/share/favicon.ico


COPY branding/app-logo.png /usr/local/tomcat/webapps/share/WEB-INF/classes/alfresco/share/footer/alfresco-logo.svg
# Copy the app logo directly into all theme images folders
# (replace all existing app-logo.png files)
COPY branding/app-logo.png /usr/local/tomcat/webapps/share/themes/*/images/app-logo.png
# The login page logo
COPY branding/themes/hcBlack/images/Mesob.svg /usr/local/tomcat/webapps/share/themes/default/images/alfresco.svg
COPY branding/themes/hcBlack/images/Mesob.svg /usr/local/tomcat/webapps/share/themes/lightTheme/images/alfresco.svg
COPY branding/themes/hcBlack/images/Mesob.svg /usr/local/tomcat/webapps/share/themes/greyTheme/images/alfresco.svg
COPY branding/themes/hcBlack/images/Mesob.svg /usr/local/tomcat/webapps/share/themes/greenTheme/images/alfresco.svg
COPY branding/themes/hcBlack/images/Mesob.svg /usr/local/tomcat/webapps/share/themes/yellowTheme/images/alfresco.svg
COPY branding/themes/hcBlack/images/Mesob.svg /usr/local/tomcat/webapps/share/themes/gdocs/images/alfresco.svg
COPY branding/themes/hcBlack/images/Mesob.svg /usr/local/tomcat/webapps/share/themes/hcBlack/images/alfresco.svg
# Replace app-logo-48.png in all themes
COPY branding/themes/app-logo-48.png /usr/local/tomcat/webapps/share/themes/default/images/app-logo.png
COPY branding/themes/app-logo-48.png /usr/local/tomcat/webapps/share/themes/gdocs/images/app-logo.png
COPY branding/themes/app-logo-48.png /usr/local/tomcat/webapps/share/themes/greenTheme/images/app-logo.png
COPY branding/themes/app-logo-48.png /usr/local/tomcat/webapps/share/themes/greyTheme/images/app-logo.png
COPY branding/themes/app-logo-48.png /usr/local/tomcat/webapps/share/themes/hcBlack/images/app-logo.png
COPY branding/themes/app-logo-48.png /usr/local/tomcat/webapps/share/themes/lightTheme/images/app-logo.png
COPY branding/themes/app-logo-48.png /usr/local/tomcat/webapps/share/themes/yellowTheme/images/app-logo.png


COPY branding/messages/login.properties /usr/local/tomcat/webapps/share/WEB-INF/classes/alfresco/messages/
COPY branding/messages/slingshot.properties /usr/local/tomcat/webapps/share/WEB-INF/classes/alfresco/messages/
COPY branding/messages/slingshot_en.properties /usr/local/tomcat/webapps/share/WEB-INF/classes/alfresco/messages/

# footer
COPY branding/messages/share-footer.properties /usr/local/tomcat/webapps/share/WEB-INF/classes/alfresco/messages/
COPY branding/messages/share-footer_en.properties /usr/local/tomcat/webapps/share/WEB-INF/classes/alfresco/messages/


COPY branding/loginbg.png /usr/local/tomcat/webapps/share/templates/login/images/loginbg.png
COPY branding/login.css /usr/local/tomcat/webapps/share/components/guest/login.css

# COPY branding/login.css /usr/local/tomcat/webapps/share/components/guest/login.css

# Footer Image 
COPY branding/Mesob-short-png.svg /usr/local/tomcat/webapps/share/components/images/alfresco-logo.svg

# Footer Text
COPY branding/footer.get.html.ftl /usr/local/tomcat/webapps/share/WEB-INF/classes/alfresco/site-webscripts/org/alfresco/components/footer/footer.get.html.ftl

# Copy the custom Share configuration into the container
COPY branding/share-config-custom.xml.template /usr/local/tomcat/shared/classes/alfresco/web-extension/share-config-custom.xml.template
# Install envsubst (Alfresco Share 25.3.0 is Rocky Linux-based)
USER root
RUN yum install -y gettext

# Copy entrypoint
COPY entrypoint.sh /entrypoint.sh
RUN chmod +x /entrypoint.sh

ENTRYPOINT ["/entrypoint.sh"]
CMD ["catalina.sh", "run"]
RUN rm -rf /usr/local/tomcat/work/*