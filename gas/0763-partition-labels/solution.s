# LeetCode 763. Partition Labels
# int *partitionLabels(char *s, int *returnSize)
# 先记录每个字母最后出现位置，再线性扫描：end 取当前区间内出现的所有字母的最后位置最大值，
# 走到 end 就切一段。
#
# System V AMD64 ABI: rdi = s, rsi = returnSize

    .text
    .globl  partitionLabels
    .type   partitionLabels, @function
partitionLabels:
    pushq   %rbx
    pushq   %rbp
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15

    movq    %rdi, %r12              # s
    movq    %rsi, %r13              # returnSize
    leaq    pl_last(%rip), %rdi
    movl    $-1, %eax
    movl    $26, %ecx
    cld
    rep stosl
    xorl    %ecx, %ecx
.Lpl_s1:
    movzbl  (%r12,%rcx), %eax
    testl   %eax, %eax
    jz      .Lpl_s1end
    subl    $97, %eax               # 'a'
    leaq    pl_last(%rip), %rdi
    movl    %ecx, (%rdi,%rax,4)     # 最后出现位置
    incl    %ecx
    jmp     .Lpl_s1
.Lpl_s1end:
    movl    %ecx, %r14d             # 长度
    xorl    %ebx, %ebx              # start
    xorl    %ebp, %ebp              # 段数
    leaq    pl_out(%rip), %r15
.Lpl_seg:
    cmpl    %r14d, %ebx
    jge     .Lpl_done
    movl    %ebx, %r8d              # end
    movl    %ebx, %ecx
.Lpl_scan:
    cmpl    %r8d, %ecx
    jg      .Lpl_close
    movzbl  (%r12,%rcx), %eax
    subl    $97, %eax               # 'a'
    leaq    pl_last(%rip), %rdi
    movl    (%rdi,%rax,4), %edx
    cmpl    %r8d, %edx
    jle     .Lpl_scannext
    movl    %edx, %r8d
.Lpl_scannext:
    incl    %ecx
    jmp     .Lpl_scan
.Lpl_close:
    movl    %r8d, %eax
    subl    %ebx, %eax
    incl    %eax                    # 段长
    movslq  %ebp, %rdx
    movl    %eax, (%r15,%rdx,4)
    incl    %ebp
    leal    1(%r8), %ebx
    jmp     .Lpl_seg
.Lpl_done:
    movl    %ebp, (%r13)
    leaq    pl_out(%rip), %rax
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbp
    popq    %rbx
    ret
    .size   partitionLabels, .-partitionLabels

    .bss
    .align  4
pl_last:
    .zero   104
pl_out:
    .zero   2000

    .section .note.GNU-stack,"",@progbits
