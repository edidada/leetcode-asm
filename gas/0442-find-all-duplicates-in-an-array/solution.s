# LeetCode 442. Find All Duplicates in an Array
# int *findAllDuplicates(int *nums, int numsSize, int *returnSize)
# GAS (AT&T syntax) / System V AMD64 ABI
# rdi = nums, esi = numsSize, rdx = returnSize
# 值 v 映射到下标 v-1 并用负号打标记，再次命中已标记位置即为重复值

    .text
    .globl  findDuplicates
    .type   findDuplicates, @function
findDuplicates:
    leaq    fd_res(%rip), %r8
    movl    $0, (%rdx)
    xorl    %r9d, %r9d              # 结果个数
    xorl    %ecx, %ecx
.Lfd3_loop:
    cmpl    %esi, %ecx
    jge     .Lfd3_done
    movl    (%rdi,%rcx,4), %eax
    movl    %eax, %r10d
    sarl    $31, %r10d
    xorl    %r10d, %eax
    subl    %r10d, %eax             # 取绝对值
    decl    %eax                    # 目标下标
    movl    (%rdi,%rax,4), %r11d
    testl   %r11d, %r11d
    jle     .Lfd3_dup
    negl    %r11d
    movl    %r11d, (%rdi,%rax,4)    # 打上负标记
    jmp     .Lfd3_next
.Lfd3_dup:
    movl    %eax, %r11d
    incl    %r11d
    movl    %r11d, (%r8,%r9,4)
    incl    %r9d
.Lfd3_next:
    incl    %ecx
    jmp     .Lfd3_loop
.Lfd3_done:
    movl    %r9d, (%rdx)
    movq    %r8, %rax
    ret
    .size   findDuplicates, .-findDuplicates

    .bss
    .align  4
fd_res:
    .zero   200004

    .section .note.GNU-stack,"",@progbits