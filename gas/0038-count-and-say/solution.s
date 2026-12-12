# LeetCode 38. Count and Say
# char *countAndSay(int n)
#
# 从 "1" 开始做 n-1 轮外观数列：每轮扫描当前串，统计连续相同字符的个数，
# 把「个数数字 + 字符」追加到另一个缓冲区，然后交换两个缓冲区。
# n <= 30，最长串 4462 字节，两个 4608 字节的 .bss 缓冲足够。
#
# System V AMD64 ABI: edi = n

    .bss
cs_a: .space 4608
cs_b: .space 4608

    .text
    .globl countAndSay
    .type countAndSay, @function
countAndSay:
    pushq   %rbx
    pushq   %r12
    pushq   %r13
    pushq   %r14

    leaq    cs_a(%rip), %r12
    leaq    cs_b(%rip), %r13
    movb    $49, (%r12)             # '1'
    movb    $0, 1(%r12)
    movl    $2, %r14d               # 轮次
.Lcs_round:
    cmpl    %edi, %r14d
    jg      .Lcs_done

    xorl    %r8d, %r8d              # 读下标
    xorl    %r9d, %r9d              # 写下标
.Lcs_enc:
    movzbl  (%r12,%r8), %eax
    testb   %al, %al
    je      .Lcs_enc_done
    movl    $1, %ecx
.Lcs_cnt:
    movzbl  1(%r12,%r8), %edx
    cmpl    %eax, %edx
    jne     .Lcs_flush
    incl    %ecx
    incl    %r8d
    jmp     .Lcs_cnt
.Lcs_flush:
    movl    %ecx, %edx
    addl    $48, %edx
    movb    %dl, (%r13,%r9)
    incl    %r9d
    movb    %al, (%r13,%r9)
    incl    %r9d
    incl    %r8d
    jmp     .Lcs_enc
.Lcs_enc_done:
    movslq  %r9d, %rdx
    movb    $0, (%r13,%rdx)

    movq    %r12, %rax              # 交换读写缓冲
    movq    %r13, %r12
    movq    %rax, %r13
    incl    %r14d
    jmp     .Lcs_round
.Lcs_done:
    movq    %r12, %rax
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbx
    ret
    .size countAndSay, .-countAndSay

    .section .note.GNU-stack,"",@progbits
