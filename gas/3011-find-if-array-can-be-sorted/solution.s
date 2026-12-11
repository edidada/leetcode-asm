# LeetCode 3011. Find if Array Can Be Sorted
# bool canSortArray(int *nums, int numsSize)
# 只有 popcount 相同的相邻元素才能交换，因此按 popcount 分成连续组，
# 每组内部可以任意排序；检查组间是否满足前一组的最大值 <= 后一组的最小值。
#
# System V AMD64 ABI: rdi = nums, esi = numsSize, 返回值 eax

    .text
    .globl  canSortArray
    .type   canSortArray, @function
canSortArray:
    pushq   %rbx
    pushq   %r12
    pushq   %r13
    movl    %esi, %r12d             # n
    movl    $0x80000000, %r13d      # 上一组的最大值
    xorl    %ecx, %ecx              # 下标

.Lcsa_group_loop:
    cmpl    %r12d, %ecx
    jge     .Lcsa_success
    movl    (%rdi,%rcx,4), %eax
    movl    %eax, %ebx
    xorl    %r8d, %r8d              # 当前组 popcount
.Lcsa_pc:
    testl   %ebx, %ebx
    jz      .Lcsa_pc_done
    leal    -1(%rbx), %edx
    andl    %edx, %ebx
    incl    %r8d
    jmp     .Lcsa_pc
.Lcsa_pc_done:
    movl    $0x7fffffff, %r9d       # 组内最小值
    movl    $0x80000000, %r10d      # 组内最大值

.Lcsa_group:
    cmpl    %r12d, %ecx
    jge     .Lcsa_group_end
    movl    (%rdi,%rcx,4), %eax
    movl    %eax, %ebx
    xorl    %edx, %edx
.Lcsa_pc2:
    testl   %ebx, %ebx
    jz      .Lcsa_pc2_done
    leal    -1(%rbx), %r11d
    andl    %r11d, %ebx
    incl    %edx
    jmp     .Lcsa_pc2
.Lcsa_pc2_done:
    cmpl    %r8d, %edx
    jne     .Lcsa_group_end
    cmpl    %r9d, %eax
    jge     .Lcsa_check_max
    movl    %eax, %r9d
.Lcsa_check_max:
    cmpl    %r10d, %eax
    jle     .Lcsa_next_in_group
    movl    %eax, %r10d
.Lcsa_next_in_group:
    incl    %ecx
    jmp     .Lcsa_group

.Lcsa_group_end:
    cmpl    %r13d, %r9d
    jl      .Lcsa_fail
    movl    %r10d, %r13d
    jmp     .Lcsa_group_loop

.Lcsa_success:
    movl    $1, %eax
    jmp     .Lcsa_ret
.Lcsa_fail:
    xorl    %eax, %eax
.Lcsa_ret:
    popq    %r13
    popq    %r12
    popq    %rbx
    ret
    .size   canSortArray, .-canSortArray

    .section .note.GNU-stack,"",@progbits