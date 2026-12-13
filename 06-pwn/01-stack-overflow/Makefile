# Mitigations intentionally disabled for learning:
#   -fno-stack-protector  no canary
#   -no-pie               fixed addresses (easier to reason about)
CFLAGS = -g -O0 -fno-stack-protector -no-pie \
         -Wno-deprecated-declarations -Wno-implicit-function-declaration

all: vuln vuln-arm

vuln: vuln.c            # x86-64 build (run under qemu-x86_64)
	x86_64-linux-gnu-gcc $(CFLAGS) -o $@ $<

vuln-arm: vuln.c        # native ARM64 build
	gcc $(CFLAGS) -o $@ $<

clean:
	rm -f vuln vuln-arm

.PHONY: all clean
