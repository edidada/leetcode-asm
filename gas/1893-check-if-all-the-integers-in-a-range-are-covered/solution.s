# LeetCode 1893. Check if All the Integers in a Range Are Covered
# bool isCovered(int **ranges, int rangesSize, int *rangesColSize,
#                int left, int right)
# 用布尔数组标记 1..50 中被区间覆盖的数，再检查 [left, right] 是否全部被标记。
#
# System V AMD64 ABI: rdi = ranges, esi = rangesSize, rdx = rangesColSize,
#                     ecx = left, r8d = right, 返回值 eax = 0/1

    .text
    .globl  isCovered
    .type   isCovered, @function
isCovered:
    leaq    covered(%rip), %r9

    xorl    %eax, %eax
.Lic_zero:
    cmpl    $51, %eax
    jge     .Lic_scan
    movb    $0, (%r9,%rax)
    incl    %eax
    jmp     .Lic_zero

.Lic_scan:
    xorl    %eax, %eax              # 区间下标
.Lic_loop:
    cmpl    %esi, %eax
    jge     .Lic_check
    movq    (%rdi,%rax,8), %r10
    movl    (%r10), %r11d           # lo
    movl    4(%r10), %r10d          # hi

.Lic_mark:
    cmpl    %r10d, %r11d
    jg      .Lic_next
    movb    $1, (%r9,%r11)
    incl    %r11d
    jmp     .Lic_mark

.Lic_next:
    incl    %eax
    jmp     .Lic_loop

.Lic_check:
    movl    %ecx, %eax
.Lic_check_loop:
    cmpl    %r8d, %eax
    jg      .Lic_true
    cmpb    $0, (%r9,%rax)
    je      .Lic_false
    incl    %eax
    jmp     .Lic_check_loop

.Lic_true:
    movl    $1, %eax
    ret

.Lic_false:
    xorl    %eax, %eax
    ret
    .size   isCovered, .-isCovered

    .bss
covered:
    .zero   51

    .section .note.GNU-stack,"",@progbits