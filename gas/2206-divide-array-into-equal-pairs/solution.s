# LeetCode 2206. Divide Array Into Equal Pairs
# bool divideArray(int *nums, int numsSize)
# 能两两配对当且仅当每个值出现的次数都是偶数。
# 用奇偶翻转来统计，最后检查是否全部归零。
#
# System V AMD64 ABI: rdi = nums, esi = numsSize, 返回值 eax

    .text
    .globl  divideArray
    .type   divideArray, @function
divideArray:
    leaq    pair_parity(%rip), %r8
    xorl    %ecx, %ecx

.Lda_zero:
    cmpl    $501, %ecx
    jge     .Lda_count_start
    movl    $0, (%r8,%rcx,4)
    incl    %ecx
    jmp     .Lda_zero

.Lda_count_start:
    xorl    %ecx, %ecx
.Lda_count:
    cmpl    %esi, %ecx
    jge     .Lda_verify
    movl    (%rdi,%rcx,4), %edx
    xorl    $1, (%r8,%rdx,4)        # 翻转出现次数的奇偶性
    incl    %ecx
    jmp     .Lda_count

.Lda_verify:
    xorl    %ecx, %ecx
.Lda_vloop:
    cmpl    $501, %ecx
    jge     .Lda_true
    cmpl    $0, (%r8,%rcx,4)
    jne     .Lda_false
    incl    %ecx
    jmp     .Lda_vloop

.Lda_true:
    movl    $1, %eax
    ret
.Lda_false:
    xorl    %eax, %eax
    ret
    .size   divideArray, .-divideArray

    .bss
    .align  4
pair_parity:
    .zero   2004

    .section .note.GNU-stack,"",@progbits