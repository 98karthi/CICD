FROM tomcat:latest
COPY target/sample-webapp.war /usr/local/tomcat/webapps/sample-webapp.war

