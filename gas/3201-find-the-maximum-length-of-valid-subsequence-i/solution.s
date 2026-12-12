# LeetCode 3201. Find the Maximum Length of Valid Subsequence I
# int maximumLength(int *nums, int numsSize)
# 相邻元素和的奇偶性必须相同，因此合法子序列的奇偶模式只有 4 种：
# 全偶、全奇、偶奇交替、奇偶交替。分别统计并取最大值。
#
# System V AMD64 ABI: rdi = nums, esi = numsSize, 返回值 eax

    .text
    .globl  maximumLength
    .type   maximumLength, @function
maximumLength:
    xorl    %r8d, %r8d              # 偶数个数
    xorl    %r9d, %r9d              # 奇数个数
    xorl    %ecx, %ecx
.Lml1_count:
    cmpl    %esi, %ecx
    jge     .Lml1_alt_init
    movl    (%rdi,%rcx,4), %eax
    testl   $1, %eax
    jz      .Lml1_even
    incl    %r9d
    jmp     .Lml1_next
.Lml1_even:
    incl    %r8d
.Lml1_next:
    incl    %ecx
    jmp     .Lml1_count
.Lml1_alt_init:
    movl    %r8d, %r10d
    cmpl    %r10d, %r9d
    cmovgl  %r9d, %r10d

    # 从偶开始交替
    xorl    %r8d, %r8d              # 长度
    xorl    %r9d, %r9d              # 期望奇偶性
    xorl    %ecx, %ecx
.Lml1_alt0:
    cmpl    %esi, %ecx
    jge     .Lml1_alt0_done
    movl    (%rdi,%rcx,4), %eax
    andl    $1, %eax
    cmpl    %r9d, %eax
    jne     .Lml1_alt0_next
    incl    %r8d
    xorl    $1, %r9d
.Lml1_alt0_next:
    incl    %ecx
    jmp     .Lml1_alt0
.Lml1_alt0_done:
    cmpl    %r10d, %r8d
    cmovgl  %r8d, %r10d

    # 从奇开始交替
    xorl    %r8d, %r8d
    movl    $1, %r9d
    xorl    %ecx, %ecx
.Lml1_alt1:
    cmpl    %esi, %ecx
    jge     .Lml1_alt1_done
    movl    (%rdi,%rcx,4), %eax
    andl    $1, %eax
    cmpl    %r9d, %eax
    jne     .Lml1_alt1_next
    incl    %r8d
    xorl    $1, %r9d
.Lml1_alt1_next:
    incl    %ecx
    jmp     .Lml1_alt1
.Lml1_alt1_done:
    cmpl    %r10d, %r8d
    cmovgl  %r8d, %r10d
    movl    %r10d, %eax
    ret
    .size   maximumLength, .-maximumLength

    .section .note.GNU-stack,"",@progbits