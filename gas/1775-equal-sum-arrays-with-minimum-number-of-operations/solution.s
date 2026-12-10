# LeetCode 1775. Equal Sum Arrays With Minimum Number of Operations
# int minOperationsEqualSum(int *nums1, int nums1Size,
#                           int *nums2, int nums2Size)
# 先让 sum1 不小于 sum2，需要缩小差值 delta。把和较大数组中每个元素能减少的量
# (x-1)，以及和较小数组中每个元素能增加的量 (6-x) 都统计到 1..5 的桶里，
# 从最大增益 5 开始贪心使用。
#
# System V AMD64 ABI: rdi = nums1, esi = nums1Size,
#                     rdx = nums2, ecx = nums2Size

    .text
    .globl  minOperationsEqualSum
    .type   minOperationsEqualSum, @function
minOperationsEqualSum:
    # 计算两个数组的和
    xorl    %r8d, %r8d
    xorl    %r10d, %r10d
.Les_sum1:
    cmpl    %esi, %r10d
    jge     .Les_sum1_done
    movslq  (%rdi,%r10,4), %rax
    addq    %rax, %r8
    incl    %r10d
    jmp     .Les_sum1
.Les_sum1_done:
    xorl    %r9d, %r9d
    xorl    %r10d, %r10d
.Les_sum2:
    cmpl    %ecx, %r10d
    jge     .Les_sum2_done
    movslq  (%rdx,%r10,4), %rax
    addq    %rax, %r9
    incl    %r10d
    jmp     .Les_sum2
.Les_sum2_done:
    movq    %r8, %r10
    subq    %r9, %r10               # delta = sum1 - sum2
    jns     .Les_have_delta
    xchgq   %rdx, %rdi
    xchgl   %ecx, %esi
    negq    %r10

.Les_have_delta:
    testq   %r10, %r10
    jz      .Les_zero

    leaq    eq_sum_gain(%rip), %r11
    xorl    %eax, %eax
    movl    %eax, (%r11)
    movl    %eax, 4(%r11)
    movl    %eax, 8(%r11)
    movl    %eax, 12(%r11)
    movl    %eax, 16(%r11)
    movl    %eax, 20(%r11)

    # 较大和数组：每个元素最多减少 x-1
    xorl    %r8d, %r8d
.Les_count1:
    cmpl    %esi, %r8d
    jge     .Les_count2_init
    movl    (%rdi,%r8,4), %eax
    decl    %eax
    incl    (%r11,%rax,4)
    incl    %r8d
    jmp     .Les_count1

.Les_count2_init:
    xorl    %r9d, %r9d
.Les_count2:
    cmpl    %ecx, %r9d
    jge     .Les_greedy_init
    movl    $6, %eax
    subl    (%rdx,%r9,4), %eax
    incl    (%r11,%rax,4)
    incl    %r9d
    jmp     .Les_count2

.Les_greedy_init:
    xorl    %r8d, %r8d              # 操作次数
    movl    $5, %ecx
.Les_greedy:
    testl   %ecx, %ecx
    jle     .Les_finish
    testq   %r10, %r10
    jle     .Les_finish
    movl    (%r11,%rcx,4), %r9d
    testl   %r9d, %r9d
    jz      .Les_greedy_next

    movq    %r10, %rax
    addq    %rcx, %rax
    decq    %rax
    xorl    %edx, %edx
    divq    %rcx                    # ceil(delta / g)
    cmpl    %r9d, %eax
    jle     .Les_use
    movl    %r9d, %eax
.Les_use:
    movl    %eax, %r9d              # 使用次数
    imull   %ecx, %eax
    subq    %rax, %r10
    addl    %r9d, %r8d

.Les_greedy_next:
    decl    %ecx
    jmp     .Les_greedy

.Les_finish:
    testq   %r10, %r10
    jg      .Les_impossible
    movl    %r8d, %eax
    ret
.Les_impossible:
    movl    $-1, %eax
    ret
.Les_zero:
    xorl    %eax, %eax
    ret
    .size   minOperationsEqualSum, .-minOperationsEqualSum

    .bss
    .align  4
eq_sum_gain:
    .zero   24

    .section .note.GNU-stack,"",@progbits