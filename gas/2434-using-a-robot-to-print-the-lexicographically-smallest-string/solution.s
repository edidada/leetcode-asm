# LeetCode 2434. Using a Robot to Print the Lexicographically Smallest String
# char *robotWithString(char *s)
# 预计算后缀最小字符；机器人不断把当前字符压栈，
# 只要栈顶不大于剩余字符串的最小字符就出栈。
#
# System V AMD64 ABI: rdi = s, 返回值 rax

    .text
    .globl  robotWithString
    .type   robotWithString, @function
robotWithString:
    pushq   %rbx
    pushq   %rbp
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15

    movq    %rdi, %r9               # s

    # 求长度
    xorl    %r13d, %r13d
.Lrw_len:
    cmpb    $0, (%r9,%r13)
    je      .Lrw_len_done
    incl    %r13d
    jmp     .Lrw_len
.Lrw_len_done:
    # 后缀最小值，suf[n] = 255
    leaq    rw_suf(%rip), %r8
    movb    $255, (%r8,%r13)
    movl    %r13d, %ecx
    decl    %ecx
.Lrw_suf_loop:
    testl   %ecx, %ecx
    js      .Lrw_suf_done
    movzbl  (%r9,%rcx), %eax
    movzbl  1(%r8,%rcx), %edx
    cmpb    %dl, %al
    jbe     .Lrw_suf_store
    movl    %edx, %eax
.Lrw_suf_store:
    movb    %al, (%r8,%rcx)
    decl    %ecx
    jmp     .Lrw_suf_loop
.Lrw_suf_done:
    leaq    rw_stack(%rip), %r14
    leaq    rw_out(%rip), %r15
    xorl    %ebx, %ebx              # 输入下标
    xorl    %ebp, %ebp              # 栈顶
    xorl    %r12d, %r12d            # 输出长度

.Lrw_main:
    cmpl    %r13d, %ebx
    jge     .Lrw_flush
    movzbl  (%r9,%rbx), %eax
    movb    %al, (%r14,%rbp)
    incl    %ebp
    incl    %ebx

.Lrw_flush:
    testl   %ebp, %ebp
    jz      .Lrw_after_flush
    movzbl  -1(%r14,%rbp), %eax
    movzbl  (%r8,%rbx), %edx
    cmpl    %edx, %eax
    ja      .Lrw_after_flush
    decl    %ebp
    movb    %al, (%r15,%r12)
    incl    %r12d
    jmp     .Lrw_flush

.Lrw_after_flush:
    cmpl    %r13d, %ebx
    jl      .Lrw_main

.Lrw_done:
    movb    $0, (%r15,%r12)
    movq    %r15, %rax
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbp
    popq    %rbx
    ret
    .size   robotWithString, .-robotWithString

    .bss
    .align  8
rw_out:
    .zero   100005
rw_stack:
    .zero   100005
rw_suf:
    .zero   100005

    .section .note.GNU-stack,"",@progbits