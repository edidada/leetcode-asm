# LeetCode 2375. Construct Smallest Number From DI String
# char *smallestNumber(char *pattern)
# 贪心 + 栈：依次把数字 1..n+1 压栈，遇到 'I' 或字符串结束时
# 把栈内数字全部弹出写入结果。这样每段连续的 'D' 会逆序输出，
# 得到满足条件的字典序最小排列。
#
# System V AMD64 ABI: rdi = pattern, 返回值 rax = 静态缓冲区

    .text
    .globl  smallestNumber
    .type   smallestNumber, @function
smallestNumber:
    leaq    sn_buf(%rip), %r8       # output pointer
    leaq    sn_stack(%rip), %r9     # stack base
    xorl    %r10d, %r10d            # stack pointer
    xorl    %ecx, %ecx              # next digit index
.Lsn_outer:
    leal    1(%rcx), %eax           # digit = index + 1
    movl    %eax, (%r9,%r10,4)
    incl    %r10d
    movzbl  (%rdi,%rcx), %eax
    testb   %al, %al                # pattern 结束
    jz      .Lsn_flush
    cmpb    $73, %al                # 'I'
    jne     .Lsn_next
.Lsn_flush:
.Lsn_pop:
    testl   %r10d, %r10d
    jz      .Lsn_popped
    decl    %r10d
    movl    (%r9,%r10,4), %eax
    addb    $48, %al                # '0'
    movb    %al, (%r8)
    incq    %r8
    jmp     .Lsn_pop
.Lsn_popped:
    cmpb    $0, (%rdi,%rcx)
    je      .Lsn_done
.Lsn_next:
    incl    %ecx
    jmp     .Lsn_outer
.Lsn_done:
    movb    $0, (%r8)
    leaq    sn_buf(%rip), %rax
    ret
    .size   smallestNumber, .-smallestNumber

    .bss
sn_buf:
    .zero   16
sn_stack:
    .zero   64

    .section .note.GNU-stack,"",@progbits