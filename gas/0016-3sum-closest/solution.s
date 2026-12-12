# LeetCode 16. 3Sum Closest
# int threeSumClosest(int *nums, int numsSize, int target)
#
# 把 nums 拷进 .bss 缓冲后插入排序（不修改调用方数组），再双指针夹逼：
# 固定 i，l = i+1、r = n-1，按三数之和与 target 的大小关系移动指针，
# 全程维护「与 target 差值绝对值最小」的和。
#
# System V AMD64 ABI: rdi = nums, esi = numsSize, edx = target

    .bss
    .align 4
ts_buf: .space 2000

    .text
    .globl threeSumClosest
    .type threeSumClosest, @function
threeSumClosest:
    pushq   %rbx
    pushq   %rbp
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15

    movq    %rdi, %r12              # nums
    movl    %esi, %r13d             # n
    movl    %edx, %r14d             # target
    leaq    ts_buf(%rip), %rbx

    xorl    %ecx, %ecx
.Lts_cp:
    cmpl    %r13d, %ecx
    jge     .Lts_cp_done
    movl    (%r12,%rcx,4), %eax
    movl    %eax, (%rbx,%rcx,4)
    incl    %ecx
    jmp     .Lts_cp
.Lts_cp_done:

    movl    $1, %ecx                # 插入排序
.Lts_ins_outer:
    cmpl    %r13d, %ecx
    jge     .Lts_sorted
    movl    (%rbx,%rcx,4), %eax
    movl    %ecx, %edx
    decl    %edx
.Lts_ins_inner:
    cmpl    $0, %edx
    jl      .Lts_ins_place
    movl    (%rbx,%rdx,4), %r8d
    cmpl    %eax, %r8d
    jle     .Lts_ins_place
    movl    %r8d, 4(%rbx,%rdx,4)
    decl    %edx
    jmp     .Lts_ins_inner
.Lts_ins_place:
    leal    1(%rdx), %r8d
    movl    %eax, (%rbx,%r8,4)
    incl    %ecx
    jmp     .Lts_ins_outer
.Lts_sorted:

    movl    (%rbx), %r15d           # best
    addl    4(%rbx), %r15d
    addl    8(%rbx), %r15d
    movl    %r15d, %r11d            # bestd = |best - target|
    subl    %r14d, %r11d
    movl    %r11d, %ecx
    sarl    $31, %ecx
    xorl    %ecx, %r11d
    subl    %ecx, %r11d

    xorl    %r8d, %r8d              # i
.Lts_outer:
    movl    %r13d, %eax
    subl    $2, %eax
    cmpl    %eax, %r8d
    jge     .Lts_done
    leal    1(%r8), %r9d            # l
    movl    %r13d, %r10d
    decl    %r10d                   # r
.Lts_inner:
    cmpl    %r10d, %r9d
    jge     .Lts_next_i
    movl    (%rbx,%r8,4), %eax
    addl    (%rbx,%r9,4), %eax
    addl    (%rbx,%r10,4), %eax
    cmpl    %r14d, %eax
    je      .Lts_exact

    movl    %eax, %edx              # ad = |s - target|
    subl    %r14d, %edx
    movl    %edx, %ecx
    sarl    $31, %ecx
    xorl    %ecx, %edx
    subl    %ecx, %edx
    cmpl    %r11d, %edx
    jge     .Lts_no_better
    movl    %edx, %r11d
    movl    %eax, %r15d
.Lts_no_better:
    cmpl    %r14d, %eax
    jl      .Lts_inc_l
    decl    %r10d
    jmp     .Lts_inner
.Lts_inc_l:
    incl    %r9d
    jmp     .Lts_inner
.Lts_next_i:
    incl    %r8d
    jmp     .Lts_outer
.Lts_exact:
    movl    %eax, %r15d
.Lts_done:
    movl    %r15d, %eax
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbp
    popq    %rbx
    ret
    .size threeSumClosest, .-threeSumClosest

    .section .note.GNU-stack,"",@progbits
