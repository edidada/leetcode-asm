# LeetCode 2578. Split With Minimum Sum
# int splitNum(int num)
# 把数字拆成各位，升序排序后交替分配到两个数中（先放较小的一半），
# 这样高位分到更小的数字，两个数之和最小。
#
# System V AMD64 ABI: edi = num, 返回值 eax

    .text
    .globl  splitNum
    .type   splitNum, @function
splitNum:
    subq    $32, %rsp               # 数字缓冲区
    movl    %edi, %eax
    leaq    (%rsp), %r8
    xorl    %ecx, %ecx
    movl    $10, %r9d
.Lsn_conv:
    xorl    %edx, %edx
    divl    %r9d
    movb    %dl, (%r8,%rcx)
    incl    %ecx
    testl   %eax, %eax
    jnz     .Lsn_conv

    # 插入排序（升序）
    movl    $1, %r10d
.Lsn_outer:
    cmpl    %ecx, %r10d
    jge     .Lsn_sorted
    movzbl  (%r8,%r10), %r11d
    movl    %r10d, %edx
    decl    %edx
.Lsn_inner:
    cmpl    $0, %edx
    jl      .Lsn_place
    movzbl  (%r8,%rdx), %eax
    cmpl    %r11d, %eax
    jle     .Lsn_place
    movb    %al, 1(%r8,%rdx)
    decl    %edx
    jmp     .Lsn_inner
.Lsn_place:
    movslq  %edx, %rax
    movb    %r11b, 1(%r8,%rax)
    incl    %r10d
    jmp     .Lsn_outer
.Lsn_sorted:
    xorl    %eax, %eax              # 第一个数
    xorl    %r9d, %r9d              # 第二个数
    xorl    %edx, %edx
.Lsn_acc:
    cmpl    %ecx, %edx
    jge     .Lsn_done
    movzbl  (%r8,%rdx), %r11d
    testl   $1, %edx
    jnz     .Lsn_odd
    imull   $10, %eax
    addl    %r11d, %eax
    jmp     .Lsn_next
.Lsn_odd:
    imull   $10, %r9d
    addl    %r11d, %r9d
.Lsn_next:
    incl    %edx
    jmp     .Lsn_acc
.Lsn_done:
    addl    %r9d, %eax
    addq    $32, %rsp
    ret
    .size   splitNum, .-splitNum

    .section .note.GNU-stack,"",@progbits