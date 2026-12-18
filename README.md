# Sample Web App (Tomcat + CI/CD as code)

Maven WAR project (Java 17, Servlet 4.0 / Tomcat 9) with:
- `Jenkinsfile` - declarative Jenkins pipeline
- `.github/workflows/ci-cd.yml` - GitHub Actions equivalent

## Local build
    mvn clean verify
    cp target/sample-webapp.war $CATALINA_HOME/webapps/
    # http://localhost:8080/sample-webapp/

## Tomcat setup for automated deploys
Add to `$CATALINA_HOME/conf/tomcat-users.xml`:

    <role rolename="manager-script"/>
    <user username="deployer" password="CHANGE_ME" roles="manager-script"/>

If Tomcat is not on the same machine as the browser/CI, relax the IP restriction in
`webapps/manager/META-INF/context.xml` (the RemoteAddrValve) for your CI server only.

## Jenkins setup
1. Install JDK 17 and Maven under Manage Jenkins > Tools (names: `jdk17`, `maven3`).
2. Add a Username/Password credential with id `tomcat-manager`.
3. Create a Multibranch Pipeline job pointing at this repo; it picks up the `Jenkinsfile`.
4. Edit `TOMCAT_URL` in the Jenkinsfile.

## Tomcat 10+
Replace `javax.servlet` with `jakarta.servlet` (dependency 5.0.0/6.0.0 and imports) and update web.xml namespaces.
