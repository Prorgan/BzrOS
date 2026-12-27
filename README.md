# BzrOS

Yet another minimalist operating system written in FASM. While some of the code was based on USOS, the actual architecture differs significantly. A primitive file system—complete with a fully functional file table—has finally been added.

## Boot
Very simple, designed for the x86 architecture (16-bit). It reads the file table and launches the kernel.

## Kernel
Overall, it can be classified as "monolithic".

Starting with version 1.2.0, the command interface has been separated from the main kernel file; this is an important detail, as the memory structure has undergone significant changes. The interface interacts with the kernel by writing the appropriate code into the "si" register, executing calls such as `call 0000:8600h`, and then checking the state of the "di" register.

The kernel performs the core work of launching files, reading the file table, handling reboots, and a host of other tasks.

Basic recording functions were added to the kernel in version 1.4.0. However, I believe that these "basic functions" are merely a necessary minimum, which might not be sufficient; therefore, for certain operations, you will likely still need to use separate utilities.

## Interface
A specific command line interface is used, where each command consists of a single character followed by the Enter key. This serves as the primary means for the user to interact with the operating system. The "f" command displays a list of files in the file table of the selected disk, while the "l" command allows for the execution of files from that disk; other commands are also available.
Starting with version 1.4.0, the command interface uses the value from the bootloader as the "primary drive" (by default, this is 0x00 — i.e., dl = 0).

## File system ("BzrOS-FS")
Extremely simple. Starting with version 1.2.0, the standard filename length is 2 characters (previously, it was 1 character). Also, in the file table, immediately following the byte that indicates the table's size, there is a drive letter label (which is not, in itself, a file!). The value 0x0000 serves as the end-of-table marker. The value 0xFFFF can be used to mark deleted or skipped files (which the file system intentionally ignores).
Starting with version 1.3.0, the format for specifying file parameters in the table has changed slightly. It now uses the form "dw 0xNNNN" instead of "db 0xNN". This change was made to allow for the possibility of bypassing certain limitations, should one wish to do so. Also, starting with this version, the size of the file table (in sectors) is located at the beginning of the table itself (by default, this value is 0x02; while standard BzrOS can support tables up to size 0x03, you may specify virtually any value if you use BzrOS-FS outside of the BzrOS operating system).

## Hello World
A simple built-in demonstration program. File "HL".

## Name
"Bzr" is just a random string of letters. Don't read any deep meaning into it.

## License
Released into the public domain under CC0 (see the "LICENSE" file for details).
