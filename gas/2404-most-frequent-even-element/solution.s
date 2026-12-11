# LeetCode 2404. Most Frequent Even Element
# int mostFrequentEven(int *nums, int numsSize)
# 统计 0..1000 中每个偶数出现次数，取出现次数最多且值最小的偶数。
#
# System V AMD64 ABI: rdi = nums, esi = numsSize, 返回值 eax

    .text
    .globl  mostFrequentEven
    .type   mostFrequentEven, @function
mostFrequentEven:
    leaq    mostfreq_counts(%rip), %r8
    xorl    %ecx, %ecx
.Lmfe_zero:
    cmpl    $1001, %ecx
    jge     .Lmfe_scan
    movl    $0, (%r8,%rcx,4)
    incl    %ecx
    jmp     .Lmfe_zero

.Lmfe_scan:
    xorl    %ecx, %ecx
.Lmfe_scan_loop:
    cmpl    %esi, %ecx
    jge     .Lmfe_pick
    movl    (%rdi,%rcx,4), %eax
    testl   $1, %eax
    jnz     .Lmfe_next
    incl    (%r8,%rax,4)
.Lmfe_next:
    incl    %ecx
    jmp     .Lmfe_scan_loop

.Lmfe_pick:
    xorl    %r9d, %r9d              # best count
    movl    $-1, %r10d              # best value
    xorl    %ecx, %ecx
.Lmfe_pick_loop:
    cmpl    $1001, %ecx
    jge     .Lmfe_done
    movl    (%r8,%rcx,4), %eax
    cmpl    %r9d, %eax
    jle     .Lmfe_p_next            # 严格大于才更新，保证值最小
    movl    %eax, %r9d
    movl    %ecx, %r10d
.Lmfe_p_next:
    incl    %ecx
    jmp     .Lmfe_pick_loop

.Lmfe_done:
    movl    %r10d, %eax
    ret
    .size   mostFrequentEven, .-mostFrequentEven

    .bss
    .align  4
mostfreq_counts:
    .zero   4004

    .section .note.GNU-stack,"",@progbits