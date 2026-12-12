# LeetCode 791. Custom Sort String
# char *customSortString(char *order, char *s)
#
# 统计 s 中各字母次数，先按 order 顺序输出，再把剩下的字母按字典序输出。
#
# System V AMD64 ABI: rdi = order, rsi = s, 返回值 rax

    .text
    .globl  customSortString
    .type   customSortString, @function
customSortString:
    pushq   %rbx
    leaq    cnt(%rip), %rbx
    xorl    %eax, %eax
.Lcs_clr:
    cmpl    $512, %eax
    jge     .Lcs_clr_done
    movl    $0, (%rbx,%rax,4)
    incl    %eax
    jmp     .Lcs_clr
.Lcs_clr_done:
    # 统计 s
    xorl    %ecx, %ecx
.Lcs_cnt:
    movzbl  (%rsi,%rcx), %eax
    testl   %eax, %eax
    jz      .Lcs_cnt_done
    incl    (%rbx,%rax,4)
    incl    %ecx
    jmp     .Lcs_cnt
.Lcs_cnt_done:
    leaq    buf(%rip), %r8
    xorl    %r9d, %r9d              # 输出长度
    xorl    %ecx, %ecx
.Lcs_ord:
    movzbl  (%rdi,%rcx), %eax
    testl   %eax, %eax
    jz      .Lcs_ord_done
    movl    (%rbx,%rax,4), %edx
    testl   %edx, %edx
    jz      .Lcs_ord_next
.Lcs_emit:
    movb    %al, (%r8,%r9)
    incl    %r9d
    decl    %edx
    jnz     .Lcs_emit
    movl    $0, (%rbx,%rax,4)
.Lcs_ord_next:
    incl    %ecx
    jmp     .Lcs_ord
.Lcs_ord_done:
    xorl    %ecx, %ecx
.Lcs_rest:
    cmpl    $512, %ecx
    jge     .Lcs_rest_done
    movl    (%rbx,%rcx,4), %edx
    testl   %edx, %edx
    jz      .Lcs_rest_next
    movl    %ecx, %eax
.Lcs_emit2:
    movb    %al, (%r8,%r9)
    incl    %r9d
    decl    %edx
    jnz     .Lcs_emit2
.Lcs_rest_next:
    incl    %ecx
    jmp     .Lcs_rest
.Lcs_rest_done:
    movslq  %r9d, %rax
    movb    $0, (%r8,%rax)
    movq    %r8, %rax
    popq    %rbx
    ret
    .size   customSortString, .-customSortString

    .bss
    .align  4
cnt:
    .zero   2048
buf:
    .zero   512

    .section .note.GNU-stack,"",@progbits
