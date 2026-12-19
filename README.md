# BzrOS

Yet another minimalist operating system written in FASM. While some of the code was based on USOS, the actual architecture differs significantly. A primitive file system—complete with a fully functional file table—has finally been added.

## Boot
Very simple, designed for the x86 architecture (16-bit). It reads the file table and launches the kernel.

## Kernel
Monolithic. The base interface is built into the kernel itself.
By default, you can only read or execute files (I have not included support for deleting or creating new files; please use separate programs for those tasks). You can also view a list of filenames (using the "f" command) and execute a specific file (using the "l" command) from various drives (0–9 for floppy disks, "h" for the hard disk). However, the kernel will periodically revert to drive 0 (the system floppy disk), so please exercise caution if you decide to change the system disk slot.
The "r" command is for reboot, "c" is to clear the screen.
The letter "S", which is always visible in the interface, serves as a kind of "system disk label" recorded in the file table (though it is not an actual file).

## File system
Extremely simple. Filenames consist of a single character.

## Hello World
A simple built-in demonstration program. File "H".

## Name
"Bzr" is just a random string of letters. Don't read any deep meaning into it.

## License
Released into the public domain under CC0 (see the "LICENSE" file for details).
