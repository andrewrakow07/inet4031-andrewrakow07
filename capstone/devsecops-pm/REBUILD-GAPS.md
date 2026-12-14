Rebuild Gap Log

Status
The rebuild on a fresh VM is not done.

What I ran into during this project
The protect-master rules were missing when I started, so I recreated them from the file in the repo.
The secrets example file had been deleted. I restored it.
The VM clock was far behind. Installing a time service fixed it.
Several tools needed arm64 downloads.
The local hooks only work after the install step, so every fresh copy needs it.

Steps in the README to tighten for a fresh machine
Say that git, gh and a GitHub login are needed before cloning.
List the install commands for the core tools in the README itself.

Next time
Start the rebuild earlier and put the install commands in the README so a clean machine can follow it on its own.
