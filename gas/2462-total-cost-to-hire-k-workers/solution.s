# LeetCode 2462. Total Cost to Hire K Workers
# long long totalCost(int *costs, int costsSize, int k, int candidates)
# 左右各维护一个小根堆。每轮从两个堆顶中取较小者，若相同取左侧；
# 取出后从同侧未分配区间补充下一个候选。使用数组实现二叉堆。
#
# System V AMD64 ABI: rdi = costs, esi = costsSize, edx = k, ecx = candidates

    .text
    .globl  totalCost
    .type   totalCost, @function
totalCost:
    pushq   %rbx
    pushq   %rbp
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15
    subq    $8, %rsp
    movl    %esi, (%rsp)            # n

    movq    %rdi, %r10              # costs
    movl    %edx, %ebp              # k
    movl    %ecx, %r12d             # candidates
    xorl    %ebx, %ebx              # total cost
    leaq    tc_left(%rip), %rsi
    leaq    tc_right(%rip), %rdi
    xorl    %r15d, %r15d            # left heap size
    xorl    %r8d, %r8d              # right heap size

    movl    %r12d, %r13d
    cmpl    (%rsp), %r13d
    jle     .Ltc_l_ok
    movl    (%rsp), %r13d
.Ltc_l_ok:
    movl    (%rsp), %r14d
    decl    %r14d                   # r = n - 1

    # 左堆初始为 costs[0 .. l-1]
    xorl    %eax, %eax
.Ltc_init_left:
    cmpl    %r13d, %eax
    jge     .Ltc_init_right
    movl    (%r10,%rax,4), %edx
    movl    %r15d, %ecx
.Ltc_pu_l:
    testl   %ecx, %ecx
    jz      .Ltc_pu_l_put
    leal    -1(%rcx), %r11d
    sarl    $1, %r11d
    movl    (%rsi,%r11,4), %r9d
    cmpl    %edx, %r9d
    jle     .Ltc_pu_l_put
    movl    %r9d, (%rsi,%rcx,4)
    movl    %r11d, %ecx
    jmp     .Ltc_pu_l
.Ltc_pu_l_put:
    movl    %edx, (%rsi,%rcx,4)
    incl    %r15d
    incl    %eax
    jmp     .Ltc_init_left

    # 右堆从末尾向前最多 candidates 个
.Ltc_init_right:
    cmpl    %r13d, %r14d
    jl      .Ltc_main
    cmpl    %r12d, %r8d
    jge     .Ltc_main
    movl    (%r10,%r14,4), %edx
    movl    %r8d, %ecx
.Ltc_pu_r:
    testl   %ecx, %ecx
    jz      .Ltc_pu_r_put
    leal    -1(%rcx), %r11d
    sarl    $1, %r11d
    movl    (%rdi,%r11,4), %r9d
    cmpl    %edx, %r9d
    jle     .Ltc_pu_r_put
    movl    %r9d, (%rdi,%rcx,4)
    movl    %r11d, %ecx
    jmp     .Ltc_pu_r
.Ltc_pu_r_put:
    movl    %edx, (%rdi,%rcx,4)
    incl    %r8d
    decl    %r14d
    jmp     .Ltc_init_right

.Ltc_main:
    testl   %ebp, %ebp
    jle     .Ltc_done
    testl   %r15d, %r15d
    jz      .Ltc_pick_right
    testl   %r8d, %r8d
    jz      .Ltc_pick_left
    movl    (%rsi), %eax
    cmpl    (%rdi), %eax
    jle     .Ltc_pick_left
    jmp     .Ltc_pick_right

.Ltc_pick_left:
    movslq  (%rsi), %rax
    addq    %rax, %rbx
    decl    %r15d
    jz      .Ltc_refill_left
    movl    (%rsi,%r15,4), %edx
    xorl    %ecx, %ecx
.Ltc_sift_l:
    leal    1(%rcx,%rcx), %r9d
    cmpl    %r15d, %r9d
    jge     .Ltc_sift_l_end
    leal    1(%r9), %r11d
    cmpl    %r15d, %r11d
    jge     .Ltc_sift_l_child
    movl    (%rsi,%r11,4), %eax
    cmpl    (%rsi,%r9,4), %eax
    jge     .Ltc_sift_l_child
    movl    %r11d, %r9d
.Ltc_sift_l_child:
    movl    (%rsi,%r9,4), %eax
    cmpl    %edx, %eax
    jge     .Ltc_sift_l_end
    movl    %eax, (%rsi,%rcx,4)
    movl    %r9d, %ecx
    jmp     .Ltc_sift_l
.Ltc_sift_l_end:
    movl    %edx, (%rsi,%rcx,4)
.Ltc_refill_left:
    cmpl    %r14d, %r13d
    jg      .Ltc_consume
    movl    (%r10,%r13,4), %edx
    movl    %r15d, %ecx
.Ltc_pu_l2:
    testl   %ecx, %ecx
    jz      .Ltc_pu_l2_put
    leal    -1(%rcx), %r11d
    sarl    $1, %r11d
    movl    (%rsi,%r11,4), %r9d
    cmpl    %edx, %r9d
    jle     .Ltc_pu_l2_put
    movl    %r9d, (%rsi,%rcx,4)
    movl    %r11d, %ecx
    jmp     .Ltc_pu_l2
.Ltc_pu_l2_put:
    movl    %edx, (%rsi,%rcx,4)
    incl    %r15d
    incl    %r13d
    jmp     .Ltc_consume

.Ltc_pick_right:
    movslq  (%rdi), %rax
    addq    %rax, %rbx
    decl    %r8d
    jz      .Ltc_refill_right
    movl    (%rdi,%r8,4), %edx
    xorl    %ecx, %ecx
.Ltc_sift_r:
    leal    1(%rcx,%rcx), %r9d
    cmpl    %r8d, %r9d
    jge     .Ltc_sift_r_end
    leal    1(%r9), %r11d
    cmpl    %r8d, %r11d
    jge     .Ltc_sift_r_child
    movl    (%rdi,%r11,4), %eax
    cmpl    (%rdi,%r9,4), %eax
    jge     .Ltc_sift_r_child
    movl    %r11d, %r9d
.Ltc_sift_r_child:
    movl    (%rdi,%r9,4), %eax
    cmpl    %edx, %eax
    jge     .Ltc_sift_r_end
    movl    %eax, (%rdi,%rcx,4)
    movl    %r9d, %ecx
    jmp     .Ltc_sift_r
.Ltc_sift_r_end:
    movl    %edx, (%rdi,%rcx,4)
.Ltc_refill_right:
    cmpl    %r13d, %r14d
    jl      .Ltc_consume
    movl    (%r10,%r14,4), %edx
    movl    %r8d, %ecx
.Ltc_pu_r2:
    testl   %ecx, %ecx
    jz      .Ltc_pu_r2_put
    leal    -1(%rcx), %r11d
    sarl    $1, %r11d
    movl    (%rdi,%r11,4), %r9d
    cmpl    %edx, %r9d
    jle     .Ltc_pu_r2_put
    movl    %r9d, (%rdi,%rcx,4)
    movl    %r11d, %ecx
    jmp     .Ltc_pu_r2
.Ltc_pu_r2_put:
    movl    %edx, (%rdi,%rcx,4)
    incl    %r8d
    decl    %r14d

.Ltc_consume:
    decl    %ebp
    jmp     .Ltc_main

.Ltc_done:
    movq    %rbx, %rax
    addq    $8, %rsp
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbp
    popq    %rbx
    ret
    .size   totalCost, .-totalCost

    .bss
    .align  4
tc_left:
    .zero   400020
tc_right:
    .zero   400020

    .section .note.GNU-stack,"",@progbits