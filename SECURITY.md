# Security policy

## Report a vulnerability

Use [private vulnerability reporting](https://github.com/modaslam/springboot-tar-deployable/security/advisories/new) and leave the details out of public issues. Say which commit you looked at, how to reproduce the problem and what an attacker could do with it.

Fixes go to the default branch. Older commits are not maintained.

## Before you put this on a network

The application has no authentication and serves plain HTTP. Only the health endpoint of Spring Boot Actuator is open. Run it as a user without administrator rights, behind a proxy that handles TLS.
