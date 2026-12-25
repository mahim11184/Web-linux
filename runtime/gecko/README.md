# Gecko runtime

Gecko will provide the web application engine. It is separate from the desktop shell and from low-level system services.

Integration requirements:
- use a maintained Gecko/Firefox source release;
- define a narrow native bridge for approved system capabilities;
- keep browser rendering and privileged OS services in separate processes;
- do not bundle an old Firefox ESR build as a shortcut.

No Gecko source is vendored in this repository yet.
