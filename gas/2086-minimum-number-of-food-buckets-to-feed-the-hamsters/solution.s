# LeetCode 2086. Minimum Number of Food Buckets to Feed the Hamsters
# int minimumBuckets(char *hamsters)
# 贪心：遇到还没被喂食的 H，优先在 i+1 放桶（可同时喂到 i 与 i+2）；
# 若 i+1 不可用则尝试 i-1；都不可行则返回 -1。
#
# System V AMD64 ABI: rdi = hamsters

    .text
    .globl  minimumBuckets
    .type   minimumBuckets, @function
minimumBuckets:
    xorl    %eax, %eax              # bucket count
    xorl    %ecx, %ecx              # i

.Lmb_loop:
    movb    (%rdi,%rcx), %dl
    testb   %dl, %dl
    jz      .Lmb_done
    cmpb    $72, %dl                # 'H'
    jne     .Lmb_next

    # 左边已经有桶就直接跳过
    testq   %rcx, %rcx
    jz      .Lmb_place_right
    cmpb    $66, -1(%rdi,%rcx)      # 'B'
    je      .Lmb_next

.Lmb_place_right:
    # 优先在 i+1 放桶
    leaq    1(%rcx), %r8
    cmpb    $46, (%rdi,%r8)         # '.'
    jne     .Lmb_try_left
    movb    $66, (%rdi,%r8)         # 'B'
    incl    %eax
    jmp     .Lmb_next

.Lmb_try_left:
    # 末尾的 H 只能在 i-1 放桶
    testq   %rcx, %rcx
    jz      .Lmb_impossible
    cmpb    $46, -1(%rdi,%rcx)
    jne     .Lmb_impossible
    movb    $66, -1(%rdi,%rcx)
    incl    %eax

.Lmb_next:
    incq    %rcx
    jmp     .Lmb_loop

.Lmb_impossible:
    movl    $-1, %eax
.Lmb_done:
    ret
    .size   minimumBuckets, .-minimumBuckets

    .section .note.GNU-stack,"",@progbits