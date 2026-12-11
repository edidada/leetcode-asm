# LeetCode 2657. Find the Prefix Common Array of Two Arrays
# int *findThePrefixCommonArray(int *A, int ASize, int *B, int BSize, int *returnSize)
# 维护两个数组的已见标记，逐个前缀统计公共元素个数。
#
# System V AMD64 ABI: rdi = A, esi = ASize, rdx = B, ecx = BSize, r8 = returnSize

    .text
    .globl  findThePrefixCommonArray
    .type   findThePrefixCommonArray, @function
findThePrefixCommonArray:
    pushq   %rbx
    pushq   %rbp
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15

    movq    %rdi, %r12              # A
    movq    %rdx, %r14              # B
    movl    %esi, %r15d             # ASize
    movq    %r8, %r10               # returnSize
    leaq    pc_seen_a(%rip), %rbx
    leaq    pc_seen_b(%rip), %rbp
    leaq    pc_res(%rip), %r9

    movl    %r15d, (%r10)

    # 清空标记
    xorl    %eax, %eax
.Lpca_clear:
    cmpl    $1005, %eax
    jge     .Lpca_loop_setup
    movb    $0, (%rbx,%rax)
    movb    $0, (%rbp,%rax)
    incl    %eax
    jmp     .Lpca_clear

.Lpca_loop_setup:
    xorl    %ecx, %ecx              # i
    xorl    %r11d, %r11d            # common

.Lpca_loop:
    cmpl    %r15d, %ecx
    jge     .Lpca_done
    movl    (%r12,%rcx,4), %eax     # a
    movl    (%r14,%rcx,4), %edx     # b

    cmpl    %edx, %eax
    jne     .Lpca_different
    incl    %r11d
    movb    $1, (%rbx,%rax)
    movb    $1, (%rbp,%rdx)
    jmp     .Lpca_store

.Lpca_different:
    cmpb    $0, (%rbp,%rax)
    je      .Lpca_mark_a
    incl    %r11d
.Lpca_mark_a:
    movb    $1, (%rbx,%rax)
    cmpb    $0, (%rbx,%rdx)
    je      .Lpca_mark_b
    incl    %r11d
.Lpca_mark_b:
    movb    $1, (%rbp,%rdx)

.Lpca_store:
    movl    %r11d, (%r9,%rcx,4)
    incl    %ecx
    jmp     .Lpca_loop

.Lpca_done:
    movq    %r9, %rax
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbp
    popq    %rbx
    ret
    .size   findThePrefixCommonArray, .-findThePrefixCommonArray

    .bss
    .align  1
pc_seen_a:
    .zero   1005
pc_seen_b:
    .zero   1005

    .align  4
pc_res:
    .zero   4020

    .section .note.GNU-stack,"",@progbits