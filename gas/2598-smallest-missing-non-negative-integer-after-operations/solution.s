# LeetCode 2598. Smallest Missing Non-negative Integer After Operations
# int findSmallestInteger(int *nums, int numsSize, int value)
# 统计每个余数出现的次数，然后从 0 开始逐个消耗对应余数的计数。
#
# System V AMD64 ABI: rdi = nums, esi = numsSize, edx = value

    .text
    .globl  findSmallestInteger
    .type   findSmallestInteger, @function
findSmallestInteger:
    pushq   %rbx
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15
    movq    %rdi, %r12
    movl    %esi, %r13d
    movl    %edx, %r14d
    leaq    smi_cnt(%rip), %rbx

    # 清空 value 个桶
    movq    %rbx, %rdi
    xorl    %eax, %eax
    movl    %r14d, %ecx
    cld
    rep stosl

    xorl    %ecx, %ecx
.Lsmi_count:
    cmpl    %r13d, %ecx
    jge     .Lsmi_find
    movl    (%r12,%rcx,4), %eax
    cltd
    idivl   %r14d
    testl   %edx, %edx
    jns     .Lsmi_nonneg
    addl    %r14d, %edx
.Lsmi_nonneg:
    incl    (%rbx,%rdx,4)
    incl    %ecx
    jmp     .Lsmi_count

.Lsmi_find:
    xorl    %r15d, %r15d            # m = 0
.Lsmi_scan:
    movl    %r15d, %eax
    cltd
    idivl   %r14d
    cmpl    $0, (%rbx,%rdx,4)
    jle     .Lsmi_done
    decl    (%rbx,%rdx,4)
    incl    %r15d
    jmp     .Lsmi_scan

.Lsmi_done:
    movl    %r15d, %eax
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbx
    ret
    .size   findSmallestInteger, .-findSmallestInteger

    .bss
    .align  4
smi_cnt:
    .zero   400004

    .section .note.GNU-stack,"",@progbits