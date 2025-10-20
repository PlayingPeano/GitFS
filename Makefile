CC = gcc
CFLAGS = -Wall -Wextra -pedantic -DFUSE_USE_VERSION=31 -Iinclude
LIBS = -lfuse3 -lpthread -lgit2

gitfs: main.o src/gitfs.o
	$(CC) -o gitfs main.o src/gitfs.o $(LIBS)

main.o: main.c
	$(CC) $(CFLAGS) -c main.c -o main.o

src/gitfs.o: src/gitfs.c
	$(CC) $(CFLAGS) -c src/gitfs.c -o src/gitfs.o

clean:
	rm -f main.o src/gitfs.o gitfs
