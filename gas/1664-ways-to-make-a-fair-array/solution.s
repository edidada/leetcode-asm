# LeetCode 1664. Ways to Make a Fair Array
# int waysToMakeFair(int *nums, int numsSize)
# 删除某个元素后，右侧元素的下标奇偶性会翻转。
# 用前缀和维护左侧偶数位、奇数位和以及总和，逐位置判断即可。
#
# System V AMD64 ABI: rdi = nums, esi = numsSize, 返回值 eax

    .text
    .globl  waysToMakeFair
    .type   waysToMakeFair, @function
waysToMakeFair:
    pushq   %rbx
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15

    xorl    %eax, %eax              # totalEven
    xorl    %edx, %edx              # totalOdd
    xorl    %ecx, %ecx
.Lwf_sum:
    cmpl    %esi, %ecx
    jge     .Lwf_sum_done
    movslq  (%rdi,%rcx,4), %r8
    testl   $1, %ecx
    jnz     .Lwf_sum_odd
    addq    %r8, %rax
    jmp     .Lwf_sum_next
.Lwf_sum_odd:
    addq    %r8, %rdx
.Lwf_sum_next:
    incl    %ecx
    jmp     .Lwf_sum

.Lwf_sum_done:
    xorl    %r8d, %r8d              # leftEven
    xorl    %r9d, %r9d              # leftOdd
    xorl    %r10d, %r10d            # 方案数
    xorl    %ecx, %ecx

.Lwf_iter:
    cmpl    %esi, %ecx
    jge     .Lwf_done

    movslq  (%rdi,%rcx,4), %r11

    # 右侧（不含当前元素）的偶数位和、奇数位和
    movq    %rax, %r14
    subq    %r8, %r14
    movq    %rdx, %r15
    subq    %r9, %r15
    testl   $1, %ecx
    jnz     .Lwf_i_odd
    subq    %r11, %r14              # i 为偶数，当前元素属于偶数位
    jmp     .Lwf_after_right
.Lwf_i_odd:
    subq    %r11, %r15

.Lwf_after_right:
    # 删除后右侧奇偶翻转
    movq    %r8, %r12
    addq    %r15, %r12              # 新偶数位和 = leftEven + rightOdd
    movq    %r9, %r13
    addq    %r14, %r13              # 新奇数位和 = leftOdd + rightEven
    cmpq    %r13, %r12
    jne     .Lwf_no_count
    incl    %r10d

.Lwf_no_count:
    testl   $1, %ecx
    jnz     .Lwf_left_odd
    addq    %r11, %r8
    jmp     .Lwf_next_iter
.Lwf_left_odd:
    addq    %r11, %r9

.Lwf_next_iter:
    incl    %ecx
    jmp     .Lwf_iter

.Lwf_done:
    movl    %r10d, %eax
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbx
    ret
    .size   waysToMakeFair, .-waysToMakeFair

    .section .note.GNU-stack,"",@progbits