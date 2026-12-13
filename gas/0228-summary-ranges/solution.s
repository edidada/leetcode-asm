# LeetCode 228. Summary Ranges
# char **summaryRanges(int *nums, int numsSize, int *returnSize)
# GAS (AT&T syntax) / System V AMD64 ABI
#
# 顺序扫描连续段，段首段尾写入静态缓冲区，返回指针数组。

    .bss
    .align  8
out228:
    .zero   128*8
buf228:
    .zero   8192

    .text
    .globl  summaryRanges
    .type   summaryRanges, @function
summaryRanges:
    pushq   %rbx
    pushq   %rbp
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15
    movq    %rdi, %r12
    movl    %esi, %r13d
    movq    %rdx, %r14
    xorl    %ebx, %ebx
    leaq    buf228(%rip), %r15
    xorl    %ebp, %ebp
.Lsr_loop:
    cmpl    %r13d, %ebp
    jge     .Lsr_done
    movl    %ebp, %r10d
.Lsr_scan:
    leal    1(%r10), %eax
    cmpl    %r13d, %eax
    jge     .Lsr_scand
    movl    4(%r12,%r10,4), %eax
    movl    (%r12,%r10,4), %edx
    incl    %edx
    cmpl    %edx, %eax
    jne     .Lsr_scand
    incl    %r10d
    jmp     .Lsr_scan
.Lsr_scand:
    leaq    out228(%rip), %rax
    movq    %r15, (%rax,%rbx,8)
    movl    (%r12,%rbp,4), %eax
    call    .Lsr_wnum
    cmpl    %ebp, %r10d
    je      .Lsr_single
    movb    $45, (%r15)
    incq    %r15
    movb    $62, (%r15)
    incq    %r15
    movl    (%r12,%r10,4), %eax
    call    .Lsr_wnum
.Lsr_single:
    movb    $0, (%r15)
    incq    %r15
    incl    %ebx
    leal    1(%r10), %ebp
    jmp     .Lsr_loop
.Lsr_done:
    movl    %ebx, (%r14)
    leaq    out228(%rip), %rax
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbp
    popq    %rbx
    ret
.Lsr_wnum:
    movslq  %eax, %rax
    testq   %rax, %rax
    jns     .Lsr_d0
    movb    $45, (%r15)
    incq    %r15
    negq    %rax
.Lsr_d0:
    movl    $10, %r9d
    xorl    %r8d, %r8d
.Lsr_d1:
    xorl    %edx, %edx
    divq    %r9
    addb    $48, %dl
    pushq   %rdx
    incl    %r8d
    testq   %rax, %rax
    jnz     .Lsr_d1
.Lsr_d2:
    popq    %rdx
    movb    %dl, (%r15)
    incq    %r15
    decl    %r8d
    jnz     .Lsr_d2
    ret
    .size   summaryRanges, .-summaryRanges

    .section .note.GNU-stack,"",@progbits
