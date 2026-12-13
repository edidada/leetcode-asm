# LeetCode 412. Fizz Buzz
# char **fizzBuzz(int n, int *returnSize)
# GAS (AT&T syntax) / System V AMD64 ABI
#
# 1..n 逐个判断 15/3/5 的整除性，命中的返回静态字符串，否则把数字写入静态缓冲区。

    .section .rodata
fb412:
    .string "FizzBuzz"
fz412:
    .string "Fizz"
bz412:
    .string "Buzz"

    .bss
    .align  8
out412:
    .zero   10001*8
buf412:
    .zero   80000

    .text
    .globl  fizzBuzz
    .type   fizzBuzz, @function
fizzBuzz:
    pushq   %rbx
    pushq   %rbp
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15
    movl    %edi, %r12d
    movq    %rsi, %r13
    leaq    out412(%rip), %r14
    leaq    buf412(%rip), %r15
    movl    $1, %ebx
.Lfb_loop:
    cmpl    %r12d, %ebx
    jg      .Lfb_done
    movl    %ebx, %eax
    xorl    %edx, %edx
    movl    $15, %ecx
    divl    %ecx
    testl   %edx, %edx
    jz      .Lfb_fb
    movl    %ebx, %eax
    xorl    %edx, %edx
    movl    $3, %ecx
    divl    %ecx
    testl   %edx, %edx
    jz      .Lfb_fz
    movl    %ebx, %eax
    xorl    %edx, %edx
    movl    $5, %ecx
    divl    %ecx
    testl   %edx, %edx
    jz      .Lfb_bz
    leaq    out412(%rip), %rax
    movq    %r15, -8(%rax,%rbx,8)
    movl    %ebx, %eax
    call    .Lfb_wnum
    movb    $0, (%r15)
    incq    %r15
    jmp     .Lfb_next
.Lfb_fb:
    leaq    out412(%rip), %rax
    leaq    fb412(%rip), %rdx
    movq    %rdx, -8(%rax,%rbx,8)
    jmp     .Lfb_next
.Lfb_fz:
    leaq    out412(%rip), %rax
    leaq    fz412(%rip), %rdx
    movq    %rdx, -8(%rax,%rbx,8)
    jmp     .Lfb_next
.Lfb_bz:
    leaq    out412(%rip), %rax
    leaq    bz412(%rip), %rdx
    movq    %rdx, -8(%rax,%rbx,8)
.Lfb_next:
    incl    %ebx
    jmp     .Lfb_loop
.Lfb_done:
    movl    %r12d, (%r13)
    leaq    out412(%rip), %rax
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbp
    popq    %rbx
    ret
.Lfb_wnum:
    movl    $10, %r9d
    xorl    %r8d, %r8d
.Lfb_d1:
    xorl    %edx, %edx
    divl    %r9d
    addb    $48, %dl
    pushq   %rdx
    incl    %r8d
    testl   %eax, %eax
    jnz     .Lfb_d1
.Lfb_d2:
    popq    %rdx
    movb    %dl, (%r15)
    incq    %r15
    decl    %r8d
    jnz     .Lfb_d2
    ret
    .size   fizzBuzz, .-fizzBuzz

    .section .note.GNU-stack,"",@progbits
