# LeetCode 3137. Minimum Number of Operations to Make Word K-Periodic
# int minimumOperationsToMakeKPeriodic(char *word, int k)
# 把单词切成 n/k 个长度为 k 的块，找出出现次数最多的块，
# 最少操作数就是总块数减去该最大频率。
#
# System V AMD64 ABI: rdi = word, esi = k, 返回值 eax

    .text
    .globl  minimumOperationsToMakeKPeriodic
    .type   minimumOperationsToMakeKPeriodic, @function
minimumOperationsToMakeKPeriodic:
    pushq   %rbx
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15

    movq    %rdi, %r12              # word
    movl    %esi, %r13d             # k

    # 计算字符串长度
    xorl    %eax, %eax
.Lmkp_len:
    cmpb    $0, (%r12,%rax)
    je      .Lmkp_len_done
    incl    %eax
    jmp     .Lmkp_len
.Lmkp_len_done:
    xorl    %edx, %edx
    divl    %r13d
    movl    %eax, %r14d             # blocks = len / k

    xorl    %r15d, %r15d            # 最大频率
    xorl    %ebx, %ebx              # i = 0

.Lmkp_outer:
    cmpl    %r14d, %ebx
    jge     .Lmkp_done
    xorl    %r8d, %r8d              # 与块 i 相同的数量
    xorl    %r9d, %r9d              # j = 0

.Lmkp_inner:
    cmpl    %r14d, %r9d
    jge     .Lmkp_next_i

    movl    %ebx, %eax
    imull   %r13d, %eax
    movl    %eax, %r10d             # 块 i 的偏移
    movl    %r9d, %eax
    imull   %r13d, %eax
    movl    %eax, %r11d             # 块 j 的偏移

    xorl    %ecx, %ecx              # t = 0
.Lmkp_compare:
    cmpl    %r13d, %ecx
    jge     .Lmkp_equal
    movzbl  (%r12,%r10), %eax
    cmpb    (%r12,%r11), %al
    jne     .Lmkp_not_equal
    incl    %r10d
    incl    %r11d
    incl    %ecx
    jmp     .Lmkp_compare

.Lmkp_equal:
    incl    %r8d
.Lmkp_not_equal:
    incl    %r9d
    jmp     .Lmkp_inner

.Lmkp_next_i:
    cmpl    %r15d, %r8d
    jle     .Lmkp_skip
    movl    %r8d, %r15d
.Lmkp_skip:
    incl    %ebx
    jmp     .Lmkp_outer

.Lmkp_done:
    movl    %r14d, %eax
    subl    %r15d, %eax
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbx
    ret
    .size   minimumOperationsToMakeKPeriodic, .-minimumOperationsToMakeKPeriodic

    .section .note.GNU-stack,"",@progbits