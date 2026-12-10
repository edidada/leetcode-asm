# LeetCode 2122. Recover the Original Array
# int *recoverArray(int *nums, int numsSize, int *returnSize)
# 排序后枚举 2k 等于 nums[i] - nums[0]（必须为正偶数）。固定 k 后，
# 用队列从小到大贪心配对 x 与 x+2k，原数组元素为 x+k。
#
# System V AMD64 ABI: rdi = nums, esi = numsSize, rdx = returnSize

    .text
    .globl  recoverArray
    .type   recoverArray, @function
recoverArray:
    pushq   %rbx
    pushq   %rbp
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15

    movq    %rdi, %r12              # nums
    movl    %esi, %r13d             # n
    movq    %rdx, %rbx              # returnSize

    # 插入排序（n 不超过 1000）
    movl    $1, %ecx
.Lra_sort_outer:
    cmpl    %r13d, %ecx
    jge     .Lra_sorted
    movl    (%r12,%rcx,4), %eax     # key
    movl    %ecx, %edx
    decl    %edx                    # j
.Lra_sort_inner:
    testl   %edx, %edx
    js      .Lra_insert
    cmpl    %eax, (%r12,%rdx,4)
    jle     .Lra_insert
    movl    (%r12,%rdx,4), %esi
    movl    %esi, 4(%r12,%rdx,4)
    decl    %edx
    jmp     .Lra_sort_inner
.Lra_insert:
    incl    %edx
    movl    %eax, (%r12,%rdx,4)
    incl    %ecx
    jmp     .Lra_sort_outer
.Lra_sorted:

    leaq    recover_queue(%rip), %rbp
    leaq    recover_ans(%rip), %r14
    movl    %r13d, %r15d
    sarl    $1, %r15d               # m = n / 2

    movl    $1, %r10d               # candidate index
.Lra_cand_loop:
    cmpl    %r13d, %r10d
    jge     .Lra_fail
    movl    (%r12,%r10,4), %eax
    subl    (%r12), %eax            # diff = 2k
    jle     .Lra_cand_next
    testb   $1, %al
    jnz     .Lra_cand_next

    xorl    %ecx, %ecx              # queue head
    xorl    %edx, %edx              # queue tail
    xorl    %esi, %esi              # pair count / answer count
    xorl    %edi, %edi              # index
.Lra_try_loop:
    cmpl    %r13d, %edi
    jge     .Lra_try_end
    movl    (%r12,%rdi,4), %r8d     # v
    cmpl    %edx, %ecx
    jge     .Lra_push
    movl    (%rbp,%rcx,4), %r9d     # lower
    addl    %eax, %r9d              # lower + 2k
    cmpl    %r8d, %r9d
    je      .Lra_pair
    jl      .Lra_cand_next           # 最小待配对值已无法匹配
.Lra_push:
    movl    %r8d, (%rbp,%rdx,4)
    incl    %edx
    jmp     .Lra_try_next
.Lra_pair:
    movl    (%rbp,%rcx,4), %r9d
    movl    %eax, %r11d
    sarl    $1, %r11d
    addl    %r11d, %r9d             # x + k
    movl    %r9d, (%r14,%rsi,4)
    incl    %esi
    incl    %ecx
    jmp     .Lra_try_next
.Lra_try_next:
    incl    %edi
    jmp     .Lra_try_loop
.Lra_try_end:
    cmpl    %edx, %ecx
    jne     .Lra_cand_next
    cmpl    %r15d, %esi
    jne     .Lra_cand_next
    movl    %esi, (%rbx)
    movq    %r14, %rax
    jmp     .Lra_ret
.Lra_cand_next:
    incl    %r10d
    jmp     .Lra_cand_loop

.Lra_fail:
    movl    $0, (%rbx)
    xorl    %eax, %eax
.Lra_ret:
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbp
    popq    %rbx
    ret
    .size   recoverArray, .-recoverArray

    .bss
    .align  4
recover_queue:
    .zero   400020
recover_ans:
    .zero   400020

    .section .note.GNU-stack,"",@progbits