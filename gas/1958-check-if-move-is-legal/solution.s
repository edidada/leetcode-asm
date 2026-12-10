# LeetCode 1958. Check if Move is Legal
# bool checkMove(char **board, int boardSize, int *boardColSize,
#                int rMove, int cMove, char color)
# 从落子点出发沿 8 个方向扫描：该方向相邻格必须是对方棋子，继续前进
# 直到遇到空格（该方向失败）或己方棋子（该方向合法）。
#
# System V AMD64 ABI:
#   rdi = board, esi = boardSize, rdx = boardColSize,
#   ecx = rMove, r8d = cMove, r9b = color

    .text
    .globl  checkMove
    .type   checkMove, @function
checkMove:
    pushq   %rbx
    pushq   %rbp
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15

    movq    %rdi, %rbx              # board
    movl    %esi, %r12d             # rows
    movl    (%rdx), %r13d           # cols
    movl    %ecx, %r14d             # rMove
    movl    %r8d, %r15d             # cMove
    movzbl  %r9b, %ebp              # color
    leaq    cm_dr(%rip), %rdi       # 方向行偏移表
    leaq    cm_dc(%rip), %r11       # 方向列偏移表

    xorl    %r10d, %r10d            # 方向 d
.Lcm_dir:
    cmpl    $8, %r10d
    jge     .Lcm_no

    movsbl  (%rdi,%r10), %eax
    addl    %r14d, %eax             # r
    movsbl  (%r11,%r10), %ecx
    addl    %r15d, %ecx             # c

    testl   %eax, %eax
    js      .Lcm_next
    cmpl    %r12d, %eax
    jge     .Lcm_next
    testl   %ecx, %ecx
    js      .Lcm_next
    cmpl    %r13d, %ecx
    jge     .Lcm_next

    movq    (%rbx,%rax,8), %rdx
    movzbl  (%rdx,%rcx), %edx
    cmpb    $46, %dl                # '.'
    je      .Lcm_next
    cmpb    %bpl, %dl
    je      .Lcm_next               # 相邻格必须是对方棋子

.Lcm_walk:
    movsbl  (%rdi,%r10), %esi
    addl    %esi, %eax
    movsbl  (%r11,%r10), %esi
    addl    %esi, %ecx

    testl   %eax, %eax
    js      .Lcm_next
    cmpl    %r12d, %eax
    jge     .Lcm_next
    testl   %ecx, %ecx
    js      .Lcm_next
    cmpl    %r13d, %ecx
    jge     .Lcm_next

    movq    (%rbx,%rax,8), %rdx
    movzbl  (%rdx,%rcx), %edx
    cmpb    %bpl, %dl
    je      .Lcm_yes
    cmpb    $46, %dl
    je      .Lcm_next
    jmp     .Lcm_walk

.Lcm_next:
    incl    %r10d
    jmp     .Lcm_dir

.Lcm_yes:
    movl    $1, %eax
    jmp     .Lcm_done
.Lcm_no:
    xorl    %eax, %eax
.Lcm_done:
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbp
    popq    %rbx
    ret
    .size   checkMove, .-checkMove

    .section .rodata
cm_dr:
    .byte   -1, -1, -1, 0, 0, 1, 1, 1
cm_dc:
    .byte   -1, 0, 1, -1, 1, -1, 0, 1

    .section .note.GNU-stack,"",@progbits