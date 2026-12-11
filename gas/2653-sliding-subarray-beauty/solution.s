# LeetCode 2653. Sliding Subarray Beauty
# int *getSubarrayBeauty(int *nums, int numsSize, int k, int x, int *returnSize)
# 值域 [-50, 50]，用计数数组维护滑动窗口，每次线性扫描找第 x 小。
#
# System V AMD64 ABI: rdi = nums, esi = numsSize, edx = k,
#                     ecx = x, r8 = returnSize

    .text
    .globl  getSubarrayBeauty
    .type   getSubarrayBeauty, @function
getSubarrayBeauty:
    pushq   %rbx
    pushq   %rbp
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15

    movq    %rdi, %r12              # nums
    movl    %esi, %r13d             # n
    movl    %edx, %r14d             # k
    movl    %ecx, %r15d             # x
    movq    %r8, %r10               # returnSize

    leaq    sb_cnt(%rip), %rbx
    leaq    sb_res(%rip), %rbp

    movl    %r13d, %eax
    subl    %r14d, %eax
    incl    %eax
    movl    %eax, (%r10)            # n - k + 1

    # 清空计数
    xorl    %eax, %eax
.Lsb_clear:
    cmpl    $101, %eax
    jge     .Lsb_first
    movl    $0, (%rbx,%rax,4)
    incl    %eax
    jmp     .Lsb_clear

    # 第一个窗口
.Lsb_first:
    xorl    %ecx, %ecx
.Lsb_first_loop:
    cmpl    %r14d, %ecx
    jge     .Lsb_main_setup
    movl    (%r12,%rcx,4), %eax
    addl    $50, %eax
    incl    (%rbx,%rax,4)
    incl    %ecx
    jmp     .Lsb_first_loop

.Lsb_main_setup:
    xorl    %r8d, %r8d              # 窗口起点 s
.Lsb_main:
    movl    %r13d, %eax
    subl    %r14d, %eax
    cmpl    %eax, %r8d
    jg      .Lsb_done

    # 找第 x 小
    xorl    %ecx, %ecx              # 值（0..100）
    xorl    %edx, %edx              # 累计个数
.Lsb_find:
    movl    (%rbx,%rcx,4), %eax
    addl    %eax, %edx
    cmpl    %r15d, %edx
    jge     .Lsb_found
    incl    %ecx
    jmp     .Lsb_find

.Lsb_found:
    movl    %ecx, %eax
    subl    $50, %eax
    testl   %eax, %eax
    js      .Lsb_store
    xorl    %eax, %eax              # 非负贡献 0
.Lsb_store:
    movl    %eax, (%rbp,%r8,4)

    # 滑动窗口
    movl    %r8d, %ecx
    addl    %r14d, %ecx
    cmpl    %r13d, %ecx
    jge     .Lsb_next
    movl    (%r12,%r8,4), %eax
    addl    $50, %eax
    decl    (%rbx,%rax,4)
    movl    (%r12,%rcx,4), %eax
    addl    $50, %eax
    incl    (%rbx,%rax,4)

.Lsb_next:
    incl    %r8d
    jmp     .Lsb_main

.Lsb_done:
    movq    %rbp, %rax
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbp
    popq    %rbx
    ret
    .size   getSubarrayBeauty, .-getSubarrayBeauty

    .bss
    .align  4
sb_res:
    .zero   400004
sb_cnt:
    .zero   404

    .section .note.GNU-stack,"",@progbits