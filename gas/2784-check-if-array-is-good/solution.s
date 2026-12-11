# LeetCode 2784. Check if Array is Good
# bool isGood(int *nums, int numsSize)
# 长度为 n 的「好数组」应包含 1..n-1 各一次，且 n-1 出现两次。
# 用计数数组统计并校验。
#
# System V AMD64 ABI: rdi = nums, esi = numsSize, 返回值 eax = 0/1

    .text
    .globl  isGood
    .type   isGood, @function
isGood:
    cmpl    $1, %esi
    jle     .Lig_no                 # 至少需要两个元素

    leaq    good_count(%rip), %r8
    xorl    %ecx, %ecx
.Lig_zero:
    cmpl    $101, %ecx
    jge     .Lig_scan
    movb    $0, (%r8,%rcx)
    incl    %ecx
    jmp     .Lig_zero

.Lig_scan:
    xorl    %ecx, %ecx
.Lig_scan_loop:
    cmpl    %esi, %ecx
    jge     .Lig_verify
    movl    (%rdi,%rcx,4), %eax
    cmpl    $1, %eax
    jl      .Lig_no
    leal    -1(%rsi), %edx
    cmpl    %edx, %eax
    jg      .Lig_no                 # 只允许 1..n-1
    incb    (%r8,%rax)
    incl    %ecx
    jmp     .Lig_scan_loop

.Lig_verify:
    leal    -1(%rsi), %edx          # 最大值 n-1
    cmpb    $2, (%r8,%rdx)
    jne     .Lig_no
    movl    $1, %ecx
.Lig_verify_loop:
    cmpl    %edx, %ecx
    jge     .Lig_yes
    cmpb    $1, (%r8,%rcx)
    jne     .Lig_no
    incl    %ecx
    jmp     .Lig_verify_loop

.Lig_yes:
    movl    $1, %eax
    ret
.Lig_no:
    xorl    %eax, %eax
    ret
    .size   isGood, .-isGood

    .bss
good_count:
    .zero   101

    .section .note.GNU-stack,"",@progbits