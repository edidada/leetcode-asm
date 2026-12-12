# LeetCode 37. Sudoku Solver
# void solveSudoku(char **board, int boardSize, int *boardColSize)
#
# 先把所有空格坐标收集到 .bss，再回溯：每次填一个格子，尝试 '1'..'9'，
# 用行/列/宫三个方向上的一次扫描判断冲突，填完所有空格即成功。
#
# System V AMD64 ABI: rdi = board, esi = boardSize, rdx = boardColSize

    .bss
    .align 8
.Lsd_board:
    .zero 8
.Lsd_er:
    .zero 81
.Lsd_ec:
    .zero 81
.Lsd_m:
    .zero 4

    .text
# sd_ok(edi = r, esi = c, edx = 字符值) -> eax = 1/0
.Lsd_ok:
    pushq   %rbx
    movl    %edx, %ebx              # 待填字符（div 会破坏 edx）
    movq    .Lsd_board(%rip), %r8
    movslq  %edi, %rax
    movq    (%r8,%rax,8), %r9       # row r
    xorl    %ecx, %ecx
.Lrow:
    cmpl    $9, %ecx
    jge     .Lcol_begin
    movslq  %ecx, %rax
    cmpb    %bl, (%r9,%rax)
    je      .Lbad
    incl    %ecx
    jmp     .Lrow
.Lcol_begin:
    xorl    %ecx, %ecx
.Lcol:
    cmpl    $9, %ecx
    jge     .Lbox_begin
    movq    (%r8,%rcx,8), %r9
    movslq  %esi, %rax
    cmpb    %bl, (%r9,%rax)
    je      .Lbad
    incl    %ecx
    jmp     .Lcol
.Lbox_begin:
    movl    %edi, %eax
    movl    $3, %ecx
    xorl    %edx, %edx
    divl    %ecx
    imull   $3, %eax, %eax          # br
    movl    %eax, %r10d
    movl    %esi, %eax
    xorl    %edx, %edx
    divl    %ecx
    imull   $3, %eax, %eax          # bc
    movl    %eax, %r11d
    movl    %r10d, %edi
    movl    $3, %r10d
.Lbrow:
    testl   %r10d, %r10d
    jz      .Lgood
    movslq  %edi, %rax
    movq    (%r8,%rax,8), %r9
    movl    %r11d, %esi
    movl    $3, %ecx
.Lbcol:
    testl   %ecx, %ecx
    jz      .Lbnext
    movslq  %esi, %rax
    cmpb    %bl, (%r9,%rax)
    je      .Lbad
    incl    %esi
    decl    %ecx
    jmp     .Lbcol
.Lbnext:
    incl    %edi
    decl    %r10d
    jmp     .Lbrow
.Lgood:
    movl    $1, %eax
    popq    %rbx
    ret
.Lbad:
    xorl    %eax, %eax
    popq    %rbx
    ret

# sd_rec(edi = idx) -> eax = 1/0
.Lsd_rec:
    pushq   %rbx
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15

    movl    %edi, %r12d
    cmpl    .Lsd_m(%rip), %r12d
    jge     .Lsuccess

    leaq    .Lsd_er(%rip), %rax
    movslq  %r12d, %rcx
    movzbl  (%rax,%rcx), %r13d      # r
    leaq    .Lsd_ec(%rip), %rax
    movzbl  (%rax,%rcx), %r14d      # c
    movl    $49, %r15d              # '1'
.Ltry:
    cmpl    $57, %r15d
    jg      .Lfail
    movl    %r13d, %edi
    movl    %r14d, %esi
    movl    %r15d, %edx
    call    .Lsd_ok
    testl   %eax, %eax
    jz      .Lnext
    movq    .Lsd_board(%rip), %r8
    movslq  %r13d, %rax
    movq    (%r8,%rax,8), %r9
    movslq  %r14d, %rax
    movb    %r15b, (%r9,%rax)
    movl    %r12d, %edi
    incl    %edi
    call    .Lsd_rec
    testl   %eax, %eax
    jnz     .Lsuccess
    movq    .Lsd_board(%rip), %r8
    movslq  %r13d, %rax
    movq    (%r8,%rax,8), %r9
    movslq  %r14d, %rax
    movb    $46, (%r9,%rax)         # '.'
.Lnext:
    incl    %r15d
    jmp     .Ltry
.Lfail:
    xorl    %eax, %eax
    jmp     .Lret
.Lsuccess:
    movl    $1, %eax
.Lret:
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbx
    ret

    .globl solveSudoku
    .type solveSudoku, @function
solveSudoku:
    pushq   %rbx
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15
    subq    $8, %rsp

    movq    %rdi, .Lsd_board(%rip)
    movl    $0, .Lsd_m(%rip)

    xorl    %r12d, %r12d            # r
.Lrow_scan:
    cmpl    $9, %r12d
    jge     .Lgo
    movslq  %r12d, %rax
    movq    (%rdi,%rax,8), %r13
    xorl    %r14d, %r14d            # c
.Lcol_scan:
    cmpl    $9, %r14d
    jge     .Lrow_next
    movslq  %r14d, %rax
    cmpb    $46, (%r13,%rax)
    jne     .Lcol_next
    movl    .Lsd_m(%rip), %eax
    movslq  %eax, %rcx
    leaq    .Lsd_er(%rip), %rdx
    movb    %r12b, (%rdx,%rcx)
    leaq    .Lsd_ec(%rip), %rdx
    movb    %r14b, (%rdx,%rcx)
    incl    %eax
    movl    %eax, .Lsd_m(%rip)
.Lcol_next:
    incl    %r14d
    jmp     .Lcol_scan
.Lrow_next:
    incl    %r12d
    jmp     .Lrow_scan

.Lgo:
    xorl    %edi, %edi
    call    .Lsd_rec

    addq    $8, %rsp
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbx
    ret
    .size solveSudoku, .-solveSudoku

    .section .note.GNU-stack,"",@progbits
