# System services

Planned service groups:
- device and hardware discovery;
- session and user management;
- display and input coordination;
- networking and connectivity;
- audio and power management;
- application lifecycle and permissions.

Service IPC and the service supervisor will be selected after the first Linux boot works. The goal is to reuse the useful Gonk architectural idea of distinct system services without importing the legacy Gonk stack wholesale.
