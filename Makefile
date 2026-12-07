all:
	mkdir -p bin
	gcc -O3 -std=c99 -frounding-math -Wall -Wextra fast_certifier.c -lm -o bin/fast_certifier
	./bin/fast_certifier
	lake build GeneratedCert
