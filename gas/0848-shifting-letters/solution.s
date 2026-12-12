# LeetCode 848. Shifting Letters
# char *shiftingLetters(char *s, int *shifts, int shiftsSize)
#
# 第 i 位累计位移 = shifts[i] + ... + shifts[n-1]，对 26 取模后循环移位。
#
# System V AMD64 ABI: rdi = s, rsi = shifts, edx = shiftsSize, 返回值 rax

    .text
    .globl  shiftingLetters
    .type   shiftingLetters, @function
shiftingLetters:
    pushq   %rbx
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15
    subq    $8, %rsp

    movq    %rdi, %rbx
    movq    %rsi, %r12
    movl    %edx, %r13d

    xorq    %r14, %r14
    xorl    %ecx, %ecx
.Lsl_sum:
    cmpl    %r13d, %ecx
    jge     .Lsl_sumd
    movslq  %ecx, %rax
    movslq  (%r12,%rax,4), %rdx
    addq    %rdx, %r14
    incl    %ecx
    jmp     .Lsl_sum
.Lsl_sumd:
    xorq    %r15, %r15              # 前缀和
    xorl    %ecx, %ecx
.Lsl_ap:
    cmpl    %r13d, %ecx
    jge     .Lsl_fin
    movq    %r14, %r9
    subq    %r15, %r9               # 当前累计位移
    movslq  %ecx, %rax
    movslq  (%r12,%rax,4), %r10
    addq    %r10, %r15
    # r9 %% 26
    movq    %r9, %rax
    xorl    %edx, %edx
    movl    $26, %r8d
    divq    %r8
    movq    %rdx, %r9
    # 字符移位
    movslq  %ecx, %rax
    movzbl  (%rbx,%rax), %edx
    subl    $97, %edx               # 'a'
    addl    %r9d, %edx
    movl    %edx, %eax
    xorl    %edx, %edx
    divl    %r8d
    addb    $97, %dl                # 'a'
    movslq  %ecx, %rax
    movb    %dl, (%rbx,%rax)
    incl    %ecx
    jmp     .Lsl_ap
.Lsl_fin:
    movq    %rbx, %rax
    addq    $8, %rsp
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbx
    ret
    .size   shiftingLetters, .-shiftingLetters

    .section .note.GNU-stack,"",@progbits