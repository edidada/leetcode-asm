# LeetCode 3170. Lexicographically Minimum String After Removing Stars
# char *clearStars(char *s)
# 每个 '*' 要删掉它左侧最小的字母（同字母时删最靠右的）。
# 为 26 个字母各维护一条「出现位置」链表（最新在表头），
# 遇到 '*' 就从最小的非空字母表头摘掉一个位置，最后按原顺序输出未删除的字符。
#
# System V AMD64 ABI: rdi = s, 返回值 rax

    .text
    .globl  clearStars
    .type   clearStars, @function
clearStars:
    pushq   %rbx
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15
    subq    $160, %rsp
    movq    %rdi, %r12
    xorl    %eax, %eax
.Lcs_sl:
    cmpb    $0, (%r12,%rax)
    je      .Lcs_sd
    incq    %rax
    jmp     .Lcs_sl
.Lcs_sd:
    movq    %rax, %r13
    leaq    cl_rm(%rip), %rdi
    movq    %r13, %rcx
    xorl    %eax, %eax
    cld
    rep stosb
    xorl    %ecx, %ecx
.Lcs_hi:
    cmpl    $26, %ecx
    jge     .Lcs_hd
    movl    $-1, (%rsp,%rcx,4)
    incl    %ecx
    jmp     .Lcs_hi
.Lcs_hd:
    leaq    cl_nx(%rip), %r14
    leaq    cl_rm(%rip), %rbx
    xorl    %r15d, %r15d
.Lcs_lp:
    cmpq    %r13, %r15
    jge     .Lcs_lpd
    movzbl  (%r12,%r15), %eax
    cmpb    $42, %al                # '*'
    jne     .Lcs_letter
    movb    $1, (%rbx,%r15)
    xorl    %ecx, %ecx
.Lcs_fs:
    cmpl    $26, %ecx
    jge     .Lcs_nxt
    cmpl    $0, (%rsp,%rcx,4)
    jge     .Lcs_found
    incl    %ecx
    jmp     .Lcs_fs
.Lcs_found:
    movslq  (%rsp,%rcx,4), %rax
    movb    $1, (%rbx,%rax)
    movl    (%r14,%rax,4), %edx
    movl    %edx, (%rsp,%rcx,4)
    jmp     .Lcs_nxt
.Lcs_letter:
    subl    $97, %eax               # 'a'
    cltq
    movl    (%rsp,%rax,4), %edx
    movl    %edx, (%r14,%r15,4)
    movl    %r15d, (%rsp,%rax,4)
.Lcs_nxt:
    incq    %r15
    jmp     .Lcs_lp
.Lcs_lpd:
    leaq    cl_out(%rip), %rdi
    xorl    %ecx, %ecx
    xorl    %edx, %edx
.Lcs_cp2:
    cmpq    %r13, %rcx
    jge     .Lcs_cp2d
    cmpb    $0, (%rbx,%rcx)
    jne     .Lcs_sk
    movzbl  (%r12,%rcx), %eax
    movb    %al, (%rdi,%rdx)
    incq    %rdx
.Lcs_sk:
    incq    %rcx
    jmp     .Lcs_cp2
.Lcs_cp2d:
    movb    $0, (%rdi,%rdx)
    leaq    cl_out(%rip), %rax
    addq    $160, %rsp
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbx
    ret
    .size   clearStars, .-clearStars

    .bss
cl_out:
    .zero   100005
    .align  4
cl_nx:
    .zero   400020
cl_rm:
    .zero   100005

    .section .note.GNU-stack,"",@progbits