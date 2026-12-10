# LeetCode 1524. Number of Sub-arrays With Odd Sum
# int numOfSubarrays(int *arr, int arrSize)
# 维护前缀和的奇偶性：当前前缀为奇数时，与之前偶数前缀组成奇数和的子数组；
# 反之与之前奇数前缀配对。最后对 1e9+7 取模。
#
# System V AMD64 ABI: rdi = arr, esi = arrSize

    .text
    .globl  numOfSubarrays
    .type   numOfSubarrays, @function
numOfSubarrays:
    movq    $1, %r8                 # 偶数前缀个数（含空前缀）
    xorl    %r9d, %r9d              # 奇数前缀个数
    xorl    %r10d, %r10d            # 当前前缀奇偶性
    xorl    %eax, %eax              # 答案（64 位）
    xorl    %ecx, %ecx
.Lno_loop:
    cmpl    %esi, %ecx
    jge     .Lno_finish
    movl    (%rdi,%rcx,4), %edx
    andl    $1, %edx
    xorl    %edx, %r10d
    testl   %r10d, %r10d
    jz      .Lno_even
    addq    %r8, %rax
    incq    %r9
    jmp     .Lno_next
.Lno_even:
    addq    %r9, %rax
    incq    %r8
.Lno_next:
    incl    %ecx
    jmp     .Lno_loop

.Lno_finish:
    movq    $1000000007, %rcx
    xorl    %edx, %edx
    divq    %rcx
    movl    %edx, %eax
    ret
    .size   numOfSubarrays, .-numOfSubarrays

    .section .note.GNU-stack,"",@progbits