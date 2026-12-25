# Hardware abstraction layer

The HAL is the Linux-facing hardware boundary for the OS services.

Planned responsibilities:
- discover devices through Linux device interfaces;
- expose stable device capabilities to higher-level services;
- coordinate display, input, audio, power, and network integration;
- keep hardware-specific details out of the desktop and Gecko runtime.

This directory intentionally starts as a design boundary; no fake hardware APIs are included.
