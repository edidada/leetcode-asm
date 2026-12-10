# LeetCode 448. Find All Numbers Disappeared in an Array
# int *findDisappearedNumbers(int *nums, int numsSize, int *returnSize)
# GAS (AT&T syntax) / System V AMD64 ABI
# rdi = nums, esi = numsSize, rdx = returnSize
# 标记出现过的值，再收集 1..n 中未出现的数字

    .text
    .globl  findDisappearedNumbers
    .type   findDisappearedNumbers, @function
findDisappearedNumbers:
    leaq    disappeared_seen(%rip), %r8
    movq    %rdi, %r10              # nums
    movl    %esi, %r11d             # n
    xorl    %ecx, %ecx
.Lfdn_zero:
    cmpl    %r11d, %ecx
    jg      .Lfdn_mark
    movb    $0, (%r8,%rcx)
    incl    %ecx
    jmp     .Lfdn_zero
.Lfdn_mark:
    xorl    %ecx, %ecx
.Lfdn_mark_loop:
    cmpl    %r11d, %ecx
    jge     .Lfdn_collect
    movl    (%r10,%rcx,4), %eax
    movb    $1, (%r8,%rax)
    incl    %ecx
    jmp     .Lfdn_mark_loop
.Lfdn_collect:
    leaq    disappeared_result(%rip), %r9
    xorl    %eax, %eax              # 结果个数
    movl    $1, %ecx
.Lfdn_collect_loop:
    cmpl    %r11d, %ecx
    jg      .Lfdn_done
    cmpb    $0, (%r8,%rcx)
    jne     .Lfdn_skip
    movl    %ecx, (%r9,%rax,4)
    incl    %eax
.Lfdn_skip:
    incl    %ecx
    jmp     .Lfdn_collect_loop
.Lfdn_done:
    movl    %eax, (%rdx)
    movq    %r9, %rax
    ret
    .size   findDisappearedNumbers, .-findDisappearedNumbers

    .bss
disappeared_seen:
    .zero   100001
    .align  4
disappeared_result:
    .zero   400000

    .section .note.GNU-stack,"",@progbits