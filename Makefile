CFLAGS = -std=c11 -O2 -g -Wall -Wextra
SANITIZE = -fsanitize=address,undefined -fno-sanitize-recover=all -fno-omit-frame-pointer

# LeakSanitizer is not supported by Apple's compiler
ifeq ($(shell uname -s),Linux)
LEAK_CHECK = ASAN_OPTIONS=detect_leaks=1
endif

.PHONY: build test sanitizer clean

build: main

main: main.c
	$(CC) $(CFLAGS) -o $@ main.c

main-sanitizer: main.c
	$(CC) $(CFLAGS) $(SANITIZE) -o $@ main.c

test: main
	./main

sanitizer: main-sanitizer
	$(LEAK_CHECK) ./main-sanitizer

clean:
	rm -rf main main-sanitizer *.o *.dSYM
