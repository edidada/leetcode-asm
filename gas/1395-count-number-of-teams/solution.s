# LeetCode 1395. Count Number of Teams
# int numTeams(int *rating, int ratingSize)
# 枚举所有 i < j < k 的三元组，统计严格递增或严格递减的组合数。
#
# System V AMD64 ABI: rdi = rating, esi = ratingSize, 返回值 eax

    .text
    .globl  numTeams
    .type   numTeams, @function
numTeams:
    xorl    %eax, %eax              # 答案
    xorl    %ecx, %ecx              # i
.Lnt_i:
    cmpl    %esi, %ecx
    jge     .Lnt_done
    leal    1(%rcx), %edx           # j
.Lnt_j:
    cmpl    %esi, %edx
    jge     .Lnt_next_i
    leal    1(%rdx), %r8d           # k
.Lnt_k:
    cmpl    %esi, %r8d
    jge     .Lnt_next_j

    movl    (%rdi,%rcx,4), %r9d
    movl    (%rdi,%rdx,4), %r10d
    movl    (%rdi,%r8,4), %r11d

    cmpl    %r10d, %r9d
    jge     .Lnt_try_dec
    cmpl    %r11d, %r10d
    jge     .Lnt_next_k
    incl    %eax
    jmp     .Lnt_next_k

.Lnt_try_dec:
    cmpl    %r10d, %r9d
    jle     .Lnt_next_k
    cmpl    %r11d, %r10d
    jle     .Lnt_next_k
    incl    %eax

.Lnt_next_k:
    incl    %r8d
    jmp     .Lnt_k
.Lnt_next_j:
    incl    %edx
    jmp     .Lnt_j
.Lnt_next_i:
    incl    %ecx
    jmp     .Lnt_i
.Lnt_done:
    ret
    .size   numTeams, .-numTeams

    .section .note.GNU-stack,"",@progbits