# LeetCode 2106. Maximum Fruits Harvested After at Most K Steps
# int maxTotalFruits(int **fruits, int fruitsSize, int *fruitsColSize,
#                    int startPos, int k)
# 前缀和加双指针。覆盖区间 [l, r] 的最少步数为
#   (pos[r] - pos[l]) + min(|start - pos[l]|, |pos[r] - start|)
# 对每个右端点收缩左端点，使步数不超过 k，再用前缀和取水果数。
#
# System V AMD64 ABI: rdi = fruits, esi = fruitsSize, rdx = fruitsColSize
#                     ecx = startPos, r8d = k

    .text
    .globl  maxTotalFruits
    .type   maxTotalFruits, @function
maxTotalFruits:
    pushq   %rbx
    pushq   %rbp
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15

    movq    %rdi, %r12              # fruits
    movl    %esi, %r13d             # n
    movl    %ecx, %r14d             # startPos
    movl    %r8d, %r15d             # k
    leaq    fruit_pref(%rip), %rbp

    # prefix[i] = amount[0..i]
    xorl    %ecx, %ecx
    xorl    %eax, %eax
.Lmf_pref_loop:
    cmpl    %r13d, %ecx
    jge     .Lmf_pref_done
    movq    (%r12,%rcx,8), %rdx
    addl    4(%rdx), %eax
    movl    %eax, (%rbp,%rcx,4)
    incl    %ecx
    jmp     .Lmf_pref_loop
.Lmf_pref_done:

    xorl    %ebx, %ebx              # l
    xorl    %r10d, %r10d            # r
    xorl    %r11d, %r11d            # best
.Lmf_r_loop:
    cmpl    %r13d, %r10d
    jge     .Lmf_done
.Lmf_shrink:
    cmpl    %r10d, %ebx
    jg      .Lmf_advance_r          # 区间为空
    movq    (%r12,%rbx,8), %rdx
    movl    (%rdx), %r8d            # pos[l]
    movq    (%r12,%r10,8), %rdx
    movl    (%rdx), %r9d            # pos[r]
    movl    %r9d, %eax
    subl    %r8d, %eax              # width
    # dleft = |start - pos[l]|
    movl    %r14d, %ecx
    subl    %r8d, %ecx
    movl    %ecx, %edx
    sarl    $31, %edx
    xorl    %edx, %ecx
    subl    %edx, %ecx
    # dright = |start - pos[r]|
    movl    %r14d, %edx
    subl    %r9d, %edx
    movl    %edx, %esi
    sarl    $31, %esi
    xorl    %esi, %edx
    subl    %esi, %edx
    cmpl    %edx, %ecx
    cmovg   %edx, %ecx              # min(dleft, dright)
    addl    %ecx, %eax              # cost
    cmpl    %r15d, %eax
    jle     .Lmf_window_ok
    incl    %ebx
    jmp     .Lmf_shrink
.Lmf_window_ok:
    movl    (%rbp,%r10,4), %eax
    testl   %ebx, %ebx
    jz      .Lmf_no_sub
    movl    -4(%rbp,%rbx,4), %edx
    subl    %edx, %eax
.Lmf_no_sub:
    cmpl    %r11d, %eax
    cmovg   %eax, %r11d
.Lmf_advance_r:
    incl    %r10d
    jmp     .Lmf_r_loop

.Lmf_done:
    movl    %r11d, %eax
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbp
    popq    %rbx
    ret
    .size   maxTotalFruits, .-maxTotalFruits

    .bss
    .align  4
fruit_pref:
    .zero   400020

    .section .note.GNU-stack,"",@progbits