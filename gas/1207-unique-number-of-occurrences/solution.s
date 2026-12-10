# LeetCode 1207. Unique Number of Occurrences
# bool uniqueOccurrences(int *arr, int arrSize)
# GAS (AT&T syntax) / System V AMD64 ABI
# rdi = arr, esi = arrSize, 返回值 al
# 先统计每个值出现次数，再检查这些次数是否两两不同

    .text
    .globl  uniqueOccurrences
    .type   uniqueOccurrences, @function
uniqueOccurrences:
    leaq    occurrence_count(%rip), %r8
    leaq    occurrence_seen(%rip), %r9
    xorl    %eax, %eax
.Luo_clear_count:
    cmpl    $2001, %eax
    jge     .Luo_clear_seen_init
    movl    $0, (%r8,%rax,4)
    incl    %eax
    jmp     .Luo_clear_count
.Luo_clear_seen_init:
    xorl    %eax, %eax
.Luo_clear_seen:
    cmpl    $1001, %eax
    jge     .Luo_count_init
    movb    $0, (%r9,%rax)
    incl    %eax
    jmp     .Luo_clear_seen
.Luo_count_init:
    xorl    %ecx, %ecx
.Luo_count:
    cmpl    %esi, %ecx
    jge     .Luo_check_init
    movl    (%rdi,%rcx,4), %eax
    addl    $1000, %eax             # 映射到 0..2000
    incl    (%r8,%rax,4)
    incl    %ecx
    jmp     .Luo_count
.Luo_check_init:
    xorl    %ecx, %ecx
.Luo_check:
    cmpl    $2001, %ecx
    jge     .Luo_true
    movl    (%r8,%rcx,4), %eax
    testl   %eax, %eax
    jz      .Luo_next
    cmpb    $0, (%r9,%rax)
    jne     .Luo_false             # 次数重复
    movb    $1, (%r9,%rax)
.Luo_next:
    incl    %ecx
    jmp     .Luo_check
.Luo_true:
    movl    $1, %eax
    ret
.Luo_false:
    xorl    %eax, %eax
    ret
    .size   uniqueOccurrences, .-uniqueOccurrences

    .bss
    .align  4
occurrence_count:
    .zero   8004
occurrence_seen:
    .zero   1001

    .section .note.GNU-stack,"",@progbits