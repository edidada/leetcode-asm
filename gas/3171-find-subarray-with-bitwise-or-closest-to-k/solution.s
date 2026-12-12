# LeetCode 3171. Find Subarray With Bitwise OR Closest to K
# int minimumDifference(int *nums, int numsSize, int k)
# 以每个位置结尾的子数组，其按位或只有 O(30) 种不同取值。
# 维护上一轮的取值集合（去重），与本元素做或运算得到本轮集合，
# 每轮用 |value - k| 更新答案。
#
# System V AMD64 ABI: rdi = nums, esi = numsSize, edx = k, 返回值 eax

    .text
    .globl  minimumDifference
    .type   minimumDifference, @function
minimumDifference:
    pushq   %rbx
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15
    subq    $32, %rsp
    movl    %esi, %r12d
    movl    %edx, %r13d
    leaq    od_a(%rip), %r14
    leaq    od_b(%rip), %r15
    xorl    %ebx, %ebx              # 上一轮集合大小
    movl    $0x7fffffff, %r8d       # 答案
    xorl    %ecx, %ecx
.Lmd_rl:
    cmpl    %r12d, %ecx
    jge     .Lmd_rd
    movslq  %ecx, %rax
    movl    (%rdi,%rax,4), %edx
    movl    %edx, (%rsp)
    movl    %edx, (%r15)
    movl    $1, %r9d                # 本轮集合大小
    xorl    %r10d, %r10d
.Lmd_p1:
    cmpl    %ebx, %r10d
    jge     .Lmd_p1d
    movslq  %r10d, %rax
    movl    (%r14,%rax,4), %eax
    orl     %edx, %eax
    movl    %r9d, %r11d
    decl    %r11d
    movslq  %r11d, %r11
    cmpl    (%r15,%r11,4), %eax
    je      .Lmd_p1n
    movslq  %r9d, %r11
    movl    %eax, (%r15,%r11,4)
    incl    %r9d
.Lmd_p1n:
    incl    %r10d
    jmp     .Lmd_p1
.Lmd_p1d:
    xorl    %r10d, %r10d
.Lmd_p2:
    cmpl    %r9d, %r10d
    jge     .Lmd_p2d
    movslq  %r10d, %rax
    movl    (%r15,%rax,4), %eax
    subl    %r13d, %eax
    movl    %eax, %edx
    sarl    $31, %edx
    xorl    %edx, %eax
    subl    %edx, %eax
    cmpl    %r8d, %eax
    jge     .Lmd_p2n
    movl    %eax, %r8d
.Lmd_p2n:
    incl    %r10d
    jmp     .Lmd_p2
.Lmd_p2d:
    xorl    %r10d, %r10d
.Lmd_cp3:
    cmpl    %r9d, %r10d
    jge     .Lmd_cp3d
    movslq  %r10d, %rax
    movl    (%r15,%rax,4), %edx
    movl    %edx, (%r14,%rax,4)
    incl    %r10d
    jmp     .Lmd_cp3
.Lmd_cp3d:
    movl    %r9d, %ebx
    testl   %r8d, %r8d
    jz      .Lmd_rd
    incl    %ecx
    jmp     .Lmd_rl
.Lmd_rd:
    movl    %r8d, %eax
    addq    $32, %rsp
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbx
    ret
    .size   minimumDifference, .-minimumDifference

    .bss
    .align  4
od_a:
    .zero   256
od_b:
    .zero   256

    .section .note.GNU-stack,"",@progbits