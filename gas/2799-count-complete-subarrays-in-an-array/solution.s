# LeetCode 2799. Count Complete Subarrays in an Array
# int countCompleteSubarrays(int *nums, int numsSize)
# 先统计整个数组的不同元素个数 D，然后滑动窗口统计包含全部 D 种元素的子数组数。
#
# System V AMD64 ABI: rdi = nums, esi = numsSize, 返回值 eax

    .text
    .globl  countCompleteSubarrays
    .type   countCompleteSubarrays, @function
countCompleteSubarrays:
    pushq   %r12
    pushq   %r13
    movl    %esi, %r12d             # n
    movq    %rdi, %r13              # nums

    leaq    complete_seen(%rip), %r8
    xorl    %ecx, %ecx
.Lcs_zero_seen:
    cmpl    $2001, %ecx
    jge     .Lcs_collect
    movl    $0, (%r8,%rcx,4)
    incl    %ecx
    jmp     .Lcs_zero_seen

.Lcs_collect:
    xorl    %r9d, %r9d              # 不同元素总数
    xorl    %ecx, %ecx
.Lcs_collect_loop:
    cmpl    %r12d, %ecx
    jge     .Lcs_zero_count
    movl    (%r13,%rcx,4), %eax
    cmpl    $0, (%r8,%rax,4)
    jne     .Lcs_collect_next
    movl    $1, (%r8,%rax,4)
    incl    %r9d
.Lcs_collect_next:
    incl    %ecx
    jmp     .Lcs_collect_loop

.Lcs_zero_count:
    leaq    complete_count(%rip), %r8
    xorl    %ecx, %ecx
.Lcs_zero_loop:
    cmpl    $2001, %ecx
    jge     .Lcs_slide
    movl    $0, (%r8,%rcx,4)
    incl    %ecx
    jmp     .Lcs_zero_loop

.Lcs_slide:
    xorl    %eax, %eax              # 答案
    xorl    %ecx, %ecx              # left
    xorl    %edx, %edx              # right
    xorl    %r10d, %r10d            # 窗口内不同元素数

.Lcs_loop:
    cmpl    %r12d, %edx
    jge     .Lcs_done
    movl    (%r13,%rdx,4), %r11d
    movl    (%r8,%r11,4), %esi
    testl   %esi, %esi
    jnz     .Lcs_inc
    incl    %r10d
.Lcs_inc:
    incl    %esi
    movl    %esi, (%r8,%r11,4)

.Lcs_shrink:
    cmpl    %r9d, %r10d
    jne     .Lcs_next
    movl    %r12d, %esi
    subl    %edx, %esi
    addl    %esi, %eax              # 以当前 left 开头的合法子数组数
    movl    (%r13,%rcx,4), %r11d
    movl    (%r8,%r11,4), %esi
    decl    %esi
    movl    %esi, (%r8,%r11,4)
    testl   %esi, %esi
    jnz     .Lcs_shrink_next
    decl    %r10d
.Lcs_shrink_next:
    incl    %ecx
    jmp     .Lcs_shrink

.Lcs_next:
    incl    %edx
    jmp     .Lcs_loop

.Lcs_done:
    popq    %r13
    popq    %r12
    ret
    .size   countCompleteSubarrays, .-countCompleteSubarrays

    .bss
    .align  4
complete_seen:
    .zero   8004
complete_count:
    .zero   8004

    .section .note.GNU-stack,"",@progbits