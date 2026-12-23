# springboot-tar-deployable

A Spring Boot application that Maven packages as a tar file, with scripts to start and stop it. It is a template for deploying to a plain Linux server that has Java but no containers.

## Build it

You need Java 25.

```sh
./mvnw package
```

This creates `target/springboot-tar-deployable-0.0.1-SNAPSHOT.tar` with this layout:

```
springboot-tar-deployable-0.0.1-SNAPSHOT/
  bin/
    start.sh
    shutdown.sh
  dist/
    springboot-tar-deployable-0.0.1-SNAPSHOT.jar
  README.md
```

## Deploy it

Copy the tar file to the server and unpack it:

```sh
tar -xf springboot-tar-deployable-0.0.1-SNAPSHOT.tar
cd springboot-tar-deployable-0.0.1-SNAPSHOT
```

Start the application with the name of an environment:

```sh
bin/start.sh dev
```

| Environment | Port |
| --- | --- |
| `dev` | 50001 |
| `uat` | 50002 |
| `sit` | 50003 |
| `prod` | 50004 |

Check that it is up:

```sh
curl http://localhost:50001/tar-deployable/actuator/health
```

Stop it:

```sh
bin/shutdown.sh
```

`start.sh` writes the process id to `pid.file` and the output to `logs/application.log`. It refuses to start a second copy. `shutdown.sh` lets the application finish its open requests and waits up to 40 seconds for it to stop.

## Use it for your own application

The ports and other settings for each environment are in `src/main/resources/application.yml`. The contents of the tar file are listed in `assembly/assembly.xml`. Maven fills in the application name and version in the scripts when it builds.
