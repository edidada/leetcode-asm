# LeetCode 2259. Remove Digit From Number to Maximize Result
# char *removeDigit(char *number, char digit)
# 需要在所有出现的 digit 中选一个删除，使剩下的数最大。
# 从左到右找到第一个满足 number[i+1] > digit 的位置立即删除；
# 若不存在这样的位置，则删除最后一个出现的 digit。删除后原地左移。
#
# System V AMD64 ABI: rdi = number, sil = digit, 返回值 rax = number

    .text
    .globl  removeDigit
    .type   removeDigit, @function
removeDigit:
    xorl    %ecx, %ecx              # 扫描下标
    movl    $-1, %r8d               # 最后一个出现的下标
.Lrd_scan:
    movzbl  (%rdi,%rcx), %eax
    testb   %al, %al
    jz      .Lrd_choose
    cmpb    %sil, %al
    jne     .Lrd_next
    movl    %ecx, %r8d              # 记录当前出现位置
    movzbl  1(%rdi,%rcx), %eax
    cmpb    %sil, %al
    ja      .Lrd_choose_this        # 下一位更大，删这一位最优
.Lrd_next:
    incl    %ecx
    jmp     .Lrd_scan

.Lrd_choose_this:
    movl    %ecx, %r8d

.Lrd_choose:
    leal    1(%r8), %ecx            # 源下标
    movl    %r8d, %edx              # 目标下标
.Lrd_shift:
    movzbl  (%rdi,%rcx), %eax
    movb    %al, (%rdi,%rdx)
    testb   %al, %al
    jz      .Lrd_done
    incl    %ecx
    incl    %edx
    jmp     .Lrd_shift
.Lrd_done:
    movq    %rdi, %rax
    ret
    .size   removeDigit, .-removeDigit

    .section .note.GNU-stack,"",@progbits