# LeetCode 2592. Maximize Greatness of an Array
# int maximizeGreatness(int *nums, int numsSize)
# 排序后用双指针匹配：i 指向待满足的位置，j 向后寻找严格大于 nums[i] 的元素，
# 找到就匹配一个，否则只移动 j。匹配数即为最大 greatness。
#
# System V AMD64 ABI: rdi = nums, esi = numsSize, 返回值 eax

    .text
    .globl  maximizeGreatness
    .type   maximizeGreatness, @function
maximizeGreatness:
    pushq   %r12
    pushq   %r13
    pushq   %r14
    movq    %rdi, %r12
    movl    %esi, %r13d
    movq    %r12, %rdi
    movl    %r13d, %esi
    call    .Lhs32_sort

    xorl    %r14d, %r14d            # i / 匹配数
    movl    $1, %edx                # j
.Lmg_loop:
    cmpl    %r13d, %edx
    jge     .Lmg_done
    movl    (%r12,%r14,4), %eax
    movl    (%r12,%rdx,4), %ecx
    cmpl    %eax, %ecx
    jle     .Lmg_next_j
    incl    %r14d
    incl    %edx
    jmp     .Lmg_loop
.Lmg_next_j:
    incl    %edx
    jmp     .Lmg_loop
.Lmg_done:
    movl    %r14d, %eax
    popq    %r14
    popq    %r13
    popq    %r12
    ret
    .size   maximizeGreatness, .-maximizeGreatness

# hs32_sift(int *a, int n, int i) —— 大顶堆下沉
.Lhs32_sift:
    movl    %esi, %esi
    movl    %edx, %edx
.Lhs_outer:
    movl    %edx, %eax
    addl    %eax, %eax
    incl    %eax
    cmpl    %esi, %eax
    jge     .Lhs_done
    movl    %eax, %r8d
    leal    1(%rax), %r9d
    cmpl    %esi, %r9d
    jge     .Lhs_cmp
    movl    (%rdi,%r9,4), %r10d
    movl    (%rdi,%rax,4), %r11d
    cmpl    %r11d, %r10d
    jle     .Lhs_cmp
    movl    %r9d, %r8d
.Lhs_cmp:
    movl    (%rdi,%rdx,4), %r10d
    movl    (%rdi,%r8,4), %r11d
    cmpl    %r10d, %r11d
    jle     .Lhs_done
    movl    %r11d, (%rdi,%rdx,4)
    movl    %r10d, (%rdi,%r8,4)
    movl    %r8d, %edx
    jmp     .Lhs_outer
.Lhs_done:
    ret

# hs32_sort(int *a, int n) —— 原地堆排序（升序）
.Lhs32_sort:
    pushq   %rbx
    pushq   %rbp
    pushq   %r12
    pushq   %r13
    pushq   %r14
    movq    %rdi, %r12
    movl    %esi, %r13d
    movl    %r13d, %ebx
    sarl    $1, %ebx
    decl    %ebx
.Lhs_build:
    cmpl    $0, %ebx
    jl      .Lhs_built
    movq    %r12, %rdi
    movl    %r13d, %esi
    movl    %ebx, %edx
    call    .Lhs32_sift
    decl    %ebx
    jmp     .Lhs_build
.Lhs_built:
    movl    %r13d, %ebp
    decl    %ebp
.Lhs_extract:
    cmpl    $0, %ebp
    jle     .Lhs_sort_done
    movl    (%r12), %eax
    movl    (%r12,%rbp,4), %ecx
    movl    %ecx, (%r12)
    movl    %eax, (%r12,%rbp,4)
    movq    %r12, %rdi
    movl    %ebp, %esi
    xorl    %edx, %edx
    call    .Lhs32_sift
    decl    %ebp
    jmp     .Lhs_extract
.Lhs_sort_done:
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbp
    popq    %rbx
    ret

    .section .note.GNU-stack,"",@progbits