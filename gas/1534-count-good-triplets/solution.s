# LeetCode 1534. Count Good Triplets
# int countGoodTriplets(int *arr, int arrSize, int a, int b, int c)
# 三重循环枚举所有 i < j < k，检查三个绝对值条件。
#
# System V AMD64 ABI: rdi = arr, esi = arrSize, edx = a, ecx = b, r8d = c

    .text
    .globl  countGoodTriplets
    .type   countGoodTriplets, @function
countGoodTriplets:
    pushq   %rbx
    pushq   %r12

    xorl    %eax, %eax              # count = 0
    xorl    %r9d, %r9d              # i = 0

.Lcg_outer:
    cmpl    %esi, %r9d
    jge     .Lcg_done
    leal    1(%r9), %r10d           # j = i + 1

.Lcg_middle:
    cmpl    %esi, %r10d
    jge     .Lcg_next_i
    leal    1(%r10), %r11d          # k = j + 1

.Lcg_inner:
    cmpl    %esi, %r11d
    jge     .Lcg_next_j

    # |arr[i] - arr[j]| <= a
    movl    (%rdi,%r9,4), %ebx
    subl    (%rdi,%r10,4), %ebx
    movl    %ebx, %r12d
    sarl    $31, %r12d
    xorl    %r12d, %ebx
    subl    %r12d, %ebx             # ebx = abs(diff)
    cmpl    %edx, %ebx
    jg      .Lcg_skip

    # |arr[j] - arr[k]| <= b
    movl    (%rdi,%r10,4), %ebx
    subl    (%rdi,%r11,4), %ebx
    movl    %ebx, %r12d
    sarl    $31, %r12d
    xorl    %r12d, %ebx
    subl    %r12d, %ebx
    cmpl    %ecx, %ebx
    jg      .Lcg_skip

    # |arr[i] - arr[k]| <= c
    movl    (%rdi,%r9,4), %ebx
    subl    (%rdi,%r11,4), %ebx
    movl    %ebx, %r12d
    sarl    $31, %r12d
    xorl    %r12d, %ebx
    subl    %r12d, %ebx
    cmpl    %r8d, %ebx
    jg      .Lcg_skip

    incl    %eax

.Lcg_skip:
    incl    %r11d
    jmp     .Lcg_inner

.Lcg_next_j:
    incl    %r10d
    jmp     .Lcg_middle

.Lcg_next_i:
    incl    %r9d
    jmp     .Lcg_outer

.Lcg_done:
    popq    %r12
    popq    %rbx
    ret
    .size   countGoodTriplets, .-countGoodTriplets

    .section .note.GNU-stack,"",@progbits