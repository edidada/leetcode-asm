# LeetCode 338. Counting Bits
# int *countBits(int n, int *returnSize)
# GAS (AT&T syntax) / System V AMD64 ABI
# edi = n, rsi = returnSize
# result[i] = result[i >> 1] + (i & 1)

    .text
    .globl  countBits
    .type   countBits, @function
countBits:
    leaq    count_bits_buffer(%rip), %r8
    leal    1(%rdi), %eax
    movl    %eax, (%rsi)            # *returnSize = n + 1
    movl    $0, (%r8)
    movl    $1, %ecx
.Lcb_loop:
    cmpl    %edi, %ecx
    jg      .Lcb_done
    movl    %ecx, %edx
    shrl    $1, %edx
    movl    (%r8,%rdx,4), %eax
    movl    %ecx, %r9d
    andl    $1, %r9d
    addl    %r9d, %eax
    movl    %eax, (%r8,%rcx,4)
    incl    %ecx
    jmp     .Lcb_loop
.Lcb_done:
    movq    %r8, %rax
    ret
    .size   countBits, .-countBits

    .bss
    .align  4
count_bits_buffer:
    .zero   400004

    .section .note.GNU-stack,"",@progbits