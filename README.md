# BzrOS

Yet another minimalist operating system written in FASM. While some of the code was based on USOS, the actual architecture differs significantly. A primitive file system—complete with a fully functional file table—has finally been added.

## Boot
Very simple, designed for the x86 architecture (16-bit). It reads the file table and launches the kernel.

## Kernel
Monolithic. The base interface is built into the kernel itself.
By default, you can only read or execute files (I have not included support for deleting or creating new files; please use separate programs for those tasks). You can also view a list of filenames (using the "f" command) and execute a specific file (using the "l" command) from various drives (0–9 for floppy disks, "h" for the hard disk). However, the kernel will periodically revert to drive 0 (the system floppy disk), so please exercise caution if you decide to change the system disk slot.
The "r" command is for reboot, "c" is to clear the screen.
The letter "S", which is always visible in the interface, serves as a kind of "system disk label" recorded in the file table (though it is not an actual file).

### Interaction between the kernel and programs
In version 1.1.0, a mechanism was added for programs to interface with the kernel using the instruction "call 0000:8200h", with an operation code specified in the "si" register (0x01 — accessing the file system to retrieve information about a specific file from the file table for subsequent operations; for this function, the "di" and "dl" registers must also be set beforehand; 0x02 — reboot). Please refer to the source code for further details.

## File system
Extremely simple. Filenames consist of a single character.

## Hello World
A simple built-in demonstration program. File "H".

## Name
"Bzr" is just a random string of letters. Don't read any deep meaning into it.

## License
Released into the public domain under CC0 (see the "LICENSE" file for details).
