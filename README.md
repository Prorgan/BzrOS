# BzrOS

Yet another minimalist operating system written in FASM. While some of the code was based on USOS, the actual architecture differs significantly. A primitive file system—complete with a fully functional file table—has finally been added.

## Boot
Very simple, designed for the x86 architecture (16-bit). It reads the file table and launches the kernel.

## Kernel
Overall, it can be classified as "monolithic".

Starting with version 1.2.0, the command interface has been separated from the main kernel file; this is an important detail, as the memory structure has undergone significant changes. The interface interacts with the kernel by writing the appropriate code into the "si" register, executing calls such as `call 0000:8600h`, and then checking the state of the "di" register.

The kernel performs the core work of launching files, reading the file table, handling reboots, and a host of other tasks.

## Interface
A specific command line interface is used, where each command consists of a single character followed by the Enter key. This serves as the primary means for the user to interact with the operating system. The "f" command displays a list of files in the file table of the selected disk, while the "l" command allows for the execution of files from that disk; other commands are also available.

## File system
Extremely simple. Starting with version 1.2.0, the standard filename length is 2 characters (previously, it was 1 character). At the beginning of the table, there is a single-character disk label (which is not a file). The value 0x0000 serves as the end-of-table marker. The value 0xFFFF can be used to mark deleted or skipped files (which the file system intentionally ignores).

## Hello World
A simple built-in demonstration program. File "HL".

## Name
"Bzr" is just a random string of letters. Don't read any deep meaning into it.

## License
Released into the public domain under CC0 (see the "LICENSE" file for details).
