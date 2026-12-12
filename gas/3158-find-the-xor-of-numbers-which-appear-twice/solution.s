# LeetCode 3158. Find the XOR of Numbers Which Appear Twice
# int duplicateNumbersXOR(int *nums, int numsSize)
# 统计每个值出现的次数，把所有恰好出现两次的值异或起来。
#
# System V AMD64 ABI: rdi = nums, esi = numsSize, 返回值 eax

    .text
    .globl  duplicateNumbersXOR
    .type   duplicateNumbersXOR, @function
duplicateNumbersXOR:
    subq    $64, %rsp
    movq    %rdi, %r8               # 保存 nums

    movq    %rsp, %rdi
    xorl    %eax, %eax
    movl    $16, %ecx
    cld
    rep stosl                       # 清空 64 字节计数器

    xorl    %ecx, %ecx
.Ldnx_count:
    cmpl    %esi, %ecx
    jge     .Ldnx_scan
    movl    (%r8,%rcx,4), %eax
    incb    (%rsp,%rax)
    incl    %ecx
    jmp     .Ldnx_count

.Ldnx_scan:
    xorl    %eax, %eax              # result = 0
    xorl    %ecx, %ecx
.Ldnx_scan_loop:
    cmpl    $64, %ecx
    jge     .Ldnx_done
    cmpb    $2, (%rsp,%rcx)
    jne     .Ldnx_next
    xorl    %ecx, %eax
.Ldnx_next:
    incl    %ecx
    jmp     .Ldnx_scan_loop

.Ldnx_done:
    addq    $64, %rsp
    ret
    .size   duplicateNumbersXOR, .-duplicateNumbersXOR

    .section .note.GNU-stack,"",@progbits