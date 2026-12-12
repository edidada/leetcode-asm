# LeetCode 3144. Minimum Substring Partition of Equal Character Frequency
# int minimumSubstringsInPartition(char *s)
# dp[i] 表示前 i 个字符的最少划分数。枚举最后一段的起点 j，
# 若 s[j..i-1] 中所有字符出现次数相同，则 dp[i] = min(dp[i], dp[j] + 1)。
#
# System V AMD64 ABI: rdi = s, 返回值 eax

    .text
    .globl  minimumSubstringsInPartition
    .type   minimumSubstringsInPartition, @function
minimumSubstringsInPartition:
    pushq   %rbx
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15
    subq    $144, %rsp
    movq    %rdi, %r12
    xorl    %eax, %eax
.Lmsp_sl:
    cmpb    $0, (%r12,%rax)
    je      .Lmsp_sd
    incq    %rax
    jmp     .Lmsp_sl
.Lmsp_sd:
    movq    %rax, %r13
    leaq    d4(%rip), %r15
    movl    $0, (%r15)
    movl    $1, %ecx
.Lmsp_di:
    cmpq    %r13, %rcx
    jg      .Lmsp_dd
    movl    $0x3f3f3f3f, (%r15,%rcx,4)
    incl    %ecx
    jmp     .Lmsp_di
.Lmsp_dd:
    movl    $1, %r8d                # i
.Lmsp_il:
    cmpq    %r13, %r8
    jg      .Lmsp_id
    xorl    %ecx, %ecx
.Lmsp_clr:
    cmpl    $26, %ecx
    jge     .Lmsp_clrd
    movl    $0, (%rsp,%rcx,4)
    incl    %ecx
    jmp     .Lmsp_clr
.Lmsp_clrd:
    movq    %r8, %r9
    decq    %r9                     # j = i - 1
.Lmsp_jl:
    testq   %r9, %r9
    js      .Lmsp_jd
    movzbl  (%r12,%r9), %eax
    subl    $97, %eax               # 'a'
    cltq
    incl    (%rsp,%rax,4)
    movl    $0x7fffffff, %r10d
    xorl    %r11d, %r11d
    xorl    %ecx, %ecx
.Lmsp_chk:
    cmpl    $26, %ecx
    jge     .Lmsp_chkd
    movl    (%rsp,%rcx,4), %eax
    testl   %eax, %eax
    jz      .Lmsp_c2
    cmpl    %r10d, %eax
    jge     .Lmsp_c1
    movl    %eax, %r10d
.Lmsp_c1:
    cmpl    %r11d, %eax
    jle     .Lmsp_c2
    movl    %eax, %r11d
.Lmsp_c2:
    incl    %ecx
    jmp     .Lmsp_chk
.Lmsp_chkd:
    cmpl    %r11d, %r10d
    jne     .Lmsp_jn
    movl    (%r15,%r9,4), %eax
    cmpl    $0x3f3f3f3f, %eax
    je      .Lmsp_jn
    incl    %eax
    movl    (%r15,%r8,4), %ecx
    cmpl    %ecx, %eax
    jge     .Lmsp_jn
    movl    %eax, (%r15,%r8,4)
.Lmsp_jn:
    decq    %r9
    jmp     .Lmsp_jl
.Lmsp_jd:
    incq    %r8
    jmp     .Lmsp_il
.Lmsp_id:
    movl    (%r15,%r13,4), %eax
    cmpl    $0x3f3f3f3f, %eax
    jne     .Lmsp_fin
    movl    $-1, %eax
.Lmsp_fin:
    addq    $144, %rsp
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbx
    ret
    .size   minimumSubstringsInPartition, .-minimumSubstringsInPartition

    .bss
    .align  4
d4:
    .zero   4020

    .section .note.GNU-stack,"",@progbits