# LeetCode 1869. Longer Contiguous Segments of Ones than Zeros
# bool checkZeroOnes(char *s)
# 分别统计最长的连续 1 段和最长的连续 0 段，比较两者长度。
#
# System V AMD64 ABI: rdi = s, 返回值 eax = 0/1

    .text
    .globl  checkZeroOnes
    .type   checkZeroOnes, @function
checkZeroOnes:
    xorl    %r8d, %r8d              # 最长连续 1
    xorl    %r9d, %r9d              # 最长连续 0
    xorl    %ecx, %ecx              # 当前连续 1
    xorl    %edx, %edx              # 当前连续 0

.Lcz_loop:
    movb    (%rdi), %al
    testb   %al, %al
    jz      .Lcz_finish
    cmpb    $49, %al                # '1'
    jne     .Lcz_is_zero

    incl    %ecx
    xorl    %edx, %edx
    cmpl    %r8d, %ecx
    jle     .Lcz_next
    movl    %ecx, %r8d
    jmp     .Lcz_next

.Lcz_is_zero:
    incl    %edx
    xorl    %ecx, %ecx
    cmpl    %r9d, %edx
    jle     .Lcz_next
    movl    %edx, %r9d

.Lcz_next:
    incq    %rdi
    jmp     .Lcz_loop

.Lcz_finish:
    cmpl    %r9d, %r8d
    setg    %al
    movzbl  %al, %eax
    ret
    .size   checkZeroOnes, .-checkZeroOnes

    .section .note.GNU-stack,"",@progbits