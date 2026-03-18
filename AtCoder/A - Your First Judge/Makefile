AS = riscv32-elf-as -mno-relax
LD = riscv32-elf-ld
.PHONY: build run

build: build/main

build/main.o: main.s
	@mkdir -p build
	$(AS) -v -o $@ $<

build/main: build/main.o
	$(LD) -o $@ $<

run: build
	qemu-riscv32 ./build/main

debug: build
	qemu-riscv32 -strace ./build/main 2>&1 | head -30
	qemu-riscv32 -d in_asm,cpu_reset,int,exec ./build/main 2>&1 | tail -60
	riscv32-elf-objdump -s -j .data build/main.o
