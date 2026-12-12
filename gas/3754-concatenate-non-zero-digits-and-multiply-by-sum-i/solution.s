# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3754. Concatenate Non-Zero Digits and Multiply by Sum I
    # long long sumAndMultiply(int n)
    # 拆位后从高位到低位跳过 0 重新拼出 x，同时累加数位和，最后返回 x * sum。
    #
    # System V AMD64 ABI: edi = n
    .bss
    .balign 4
ndigits:
    .zero 12 * 4
    .text
    .globl sumAndMultiply
sumAndMultiply:
    leaq ndigits(%rip), %r11
    movl %edi, %eax
    xorl %ecx, %ecx
.LsumAndMultiplyext:
    xorl %edx, %edx
    movl $10, %r8d
    divl %r8d
    movl %edx, (%r11,%rcx,4)
    incl %ecx
    testl %eax, %eax
    jnz .LsumAndMultiplyext
    xorq %r8, %r8  # x
    xorq %r9, %r9  # sum
    movl %ecx, %edx
    decl %edx
.LsumAndMultiplybuild:
    js .LsumAndMultiplydone
    movl (%r11,%rdx,4), %eax
    testl %eax, %eax
    jz .LsumAndMultiplynext
    imulq $10, %r8, %r8
    addq %rax, %r8
    addq %rax, %r9
.LsumAndMultiplynext:
    decl %edx
    jmp .LsumAndMultiplybuild
.LsumAndMultiplydone:
    movq %r8, %rax
    imulq %r9, %rax
    ret
    .section .note.GNU-stack,"",@progbits

