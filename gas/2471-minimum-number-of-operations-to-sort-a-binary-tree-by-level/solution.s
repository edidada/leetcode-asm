# LeetCode 2471. Minimum Number of Operations to Sort a Binary Tree by Level
# int minimumOperations(struct TreeNode *root)
# 逐层 BFS，收集每层节点值。对每层求「排序所需最少交换次数」：
# 交换次数 = 层大小 - 置换环个数。置换由当前位置映射到有序位置得到。
#
# TreeNode：val 在偏移 0，left 在偏移 8，right 在偏移 16
# System V AMD64 ABI: rdi = root, 返回值 eax

    .text
    .globl  minimumOperations
    .type   minimumOperations, @function
minimumOperations:
    pushq   %rbx
    pushq   %rbp
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15

    testq   %rdi, %rdi
    jz      .Lmo_zero

    leaq    mot_queue(%rip), %r15
    movq    %rdi, (%r15)
    xorl    %r12d, %r12d            # head
    movl    $1, %r13d               # tail
    xorl    %ebx, %ebx              # total operations

.Lmo_level:
    cmpl    %r13d, %r12d
    jge     .Lmo_done
    movl    %r13d, %ebp             # 本层结束位置
    xorl    %r14d, %r14d            # 本层元素个数

.Lmo_collect:
    cmpl    %ebp, %r12d
    jge     .Lmo_collected
    movq    (%r15,%r12,8), %rax
    incl    %r12d
    movl    (%rax), %edx
    leaq    mot_lvl(%rip), %rcx
    movl    %edx, (%rcx,%r14,4)
    incl    %r14d

    movq    8(%rax), %rdx
    testq   %rdx, %rdx
    jz      .Lmo_no_left
    movq    %rdx, (%r15,%r13,8)
    incl    %r13d
.Lmo_no_left:
    movq    16(%rax), %rdx
    testq   %rdx, %rdx
    jz      .Lmo_collect
    movq    %rdx, (%r15,%r13,8)
    incl    %r13d
    jmp     .Lmo_collect

.Lmo_collected:
    cmpl    $1, %r14d
    jle     .Lmo_level

    # 计算每个位置的稳定排名（O(m^2)，层内元素很少）
    leaq    mot_lvl(%rip), %rsi
    leaq    mot_rank(%rip), %rcx
    xorl    %edx, %edx
.Lmo_rank_i:
    cmpl    %r14d, %edx
    jge     .Lmo_rank_done
    xorl    %r8d, %r8d
    xorl    %r9d, %r9d
.Lmo_rank_j:
    cmpl    %r14d, %r9d
    jge     .Lmo_rank_store
    movl    (%rsi,%r9,4), %eax
    movl    (%rsi,%rdx,4), %r10d
    cmpl    %r10d, %eax
    jl      .Lmo_rank_less
    jg      .Lmo_rank_next
    cmpl    %edx, %r9d
    jge     .Lmo_rank_next
.Lmo_rank_less:
    incl    %r8d
.Lmo_rank_next:
    incl    %r9d
    jmp     .Lmo_rank_j
.Lmo_rank_store:
    movl    %r8d, (%rcx,%rdx,4)
    incl    %edx
    jmp     .Lmo_rank_i
.Lmo_rank_done:
    leaq    mot_vis(%rip), %rdi
    movl    %r14d, %ecx
    xorl    %eax, %eax
    cld
    rep stosb

    leaq    mot_vis(%rip), %rdi
    leaq    mot_rank(%rip), %rcx
    xorl    %edx, %edx              # i
    xorl    %r8d, %r8d              # cycles
.Lmo_cyc_outer:
    cmpl    %r14d, %edx
    jge     .Lmo_cyc_done
    cmpb    $0, (%rdi,%rdx)
    jne     .Lmo_cyc_next
    incl    %r8d
    movl    %edx, %r9d
.Lmo_cyc_walk:
    cmpb    $0, (%rdi,%r9)
    jne     .Lmo_cyc_next
    movb    $1, (%rdi,%r9)
    movl    (%rcx,%r9,4), %r9d
    jmp     .Lmo_cyc_walk
.Lmo_cyc_next:
    incl    %edx
    jmp     .Lmo_cyc_outer
.Lmo_cyc_done:
    movl    %r14d, %eax
    subl    %r8d, %eax
    addl    %eax, %ebx
    jmp     .Lmo_level

.Lmo_done:
    movl    %ebx, %eax
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbp
    popq    %rbx
    ret

.Lmo_zero:
    xorl    %eax, %eax
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbp
    popq    %rbx
    ret
    .size   minimumOperations, .-minimumOperations

    .bss
    .align  8
mot_queue:
    .zero   800040
    .align  4
mot_lvl:
    .zero   400020
mot_tmp:
    .zero   400020
mot_rank:
    .zero   400020
mot_vis:
    .zero   100005

    .section .note.GNU-stack,"",@progbits