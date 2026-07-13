CFLAGS=-ggdb -Wall -Wextra
all: hello.exe
hello.exe: hello.c
gcc $(CFLAGS) -o hello.exe hello.c