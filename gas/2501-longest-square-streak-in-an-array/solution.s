# LeetCode 2501. Longest Square Streak in an Array
# int longestSquareStreak(int *nums, int numsSize)
# 值域不大，用布尔数组标记出现过的值。对每个起始值不断平方，
# 只要平方结果仍在值域内且出现过就继续延伸，记录最长链长。
# 链长至少为 2 才有效，否则返回 -1。
#
# System V AMD64 ABI: rdi = nums, esi = numsSize, 返回值 eax

    .text
    .globl  longestSquareStreak
    .type   longestSquareStreak, @function
longestSquareStreak:
    movq    %rdi, %r9               # nums
    leaq    lss_present(%rip), %r8
    movq    %r8, %rdi
    movl    $100002, %ecx
    xorl    %eax, %eax
    cld
    rep stosb

    xorl    %ecx, %ecx
.Lls_mark:
    cmpl    %esi, %ecx
    jge     .Lls_marked
    movl    (%r9,%rcx,4), %edx
    movb    $1, (%r8,%rdx)
    incl    %ecx
    jmp     .Lls_mark

.Lls_marked:
    movl    $-1, %r10d              # best length
    xorl    %ecx, %ecx
.Lls_outer:
    cmpl    %esi, %ecx
    jge     .Lls_done
    movslq  (%r9,%rcx,4), %rax
    cmpq    $1, %rax
    jle     .Lls_next               # 1 的平方还是 1，跳过
    movl    $1, %r11d
.Lls_walk:
    imulq   %rax, %rax
    cmpq    $100000, %rax
    jg      .Lls_walk_done
    cmpb    $0, (%r8,%rax)
    je      .Lls_walk_done
    incl    %r11d
    jmp     .Lls_walk
.Lls_walk_done:
    cmpl    $2, %r11d
    jl      .Lls_next
    cmpl    %r10d, %r11d
    jle     .Lls_next
    movl    %r11d, %r10d
.Lls_next:
    incl    %ecx
    jmp     .Lls_outer

.Lls_done:
    movl    %r10d, %eax
    ret
    .size   longestSquareStreak, .-longestSquareStreak

    .bss
    .align  1
lss_present:
    .zero   100005

    .section .note.GNU-stack,"",@progbits