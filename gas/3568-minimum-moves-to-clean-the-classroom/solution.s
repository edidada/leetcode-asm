# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3568. Minimum Moves to Clean the Classroom
    # int minMoves(char **classroom, int classroomSize, int *classroomColSize,
    #              int energy)
    # BFS 状态 = (位置, 已收集垃圾的位掩码, 剩余能量)。
    # 'X' 不能通过，'L' 捡起垃圾，'R' 把能量恢复到满值。
    # 每走一步能量减 1，BFS 第一次到达“掩码全 1”的状态即为最少步数。
    #
    # System V AMD64 ABI: rdi = classroom, esi = rows, rdx = classroomColSize,
    #                     ecx = energy
    .equ MAX_STATES, 20889600
    .bss
moves_grid:
    .zero 400 * 1
moves_lit:
    .zero 400 * 4
moves_vis:
    .zero 20889600 * 1
moves_q:
    .zero 20889600 * 4
    .text
    # 尝试从当前位置走到 edi 指向的格子。
    # 输入：edi = 新位置，r8d = 当前掩码，r11d = 当前能量
    # 使用：r12 = 格子数组，rbp = visited，rbx = 队列，r13d = 格子数，
    #       r14d = 能量档位数，r15d = 满掩码
    .globl minMoves
minMoves:
    pushq %rbp
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    subq $64, %rsp
    movl %ecx, 24(%rsp)  # 满能量
    movl (%rdx), %eax
    movl %eax, 20(%rsp)  # 列数
    movl %esi, 40(%rsp)  # 行数
    movq %rdi, %r12  # classroom
    movl %esi, %r13d  # rows
    leaq moves_lit(%rip), %rbx
    leaq moves_grid(%rip), %rbp
    xorl %eax, %eax
.LminMovesclr_lit:
    movl $0, (%rbx,%rax,4)
    incl %eax
    cmpl $400, %eax
    jl .LminMovesclr_lit
    xorl %r8d, %r8d  # row
    xorl %r9d, %r9d  # 垃圾数量
    xorl %r10d, %r10d  # 起点位置
.LminMovesrow:
    cmpl %r13d, %r8d
    jge .LminMovesparsed
    movq (%r12,%r8,8), %rax
    xorl %r11d, %r11d  # col
.LminMovescol:
    cmpl 20(%rsp), %r11d
    jge .LminMovesnext_row
    movb (%rax,%r11,1), %dl
    movl %r8d, %esi
    imull 20(%rsp), %esi
    addl %r11d, %esi
    movb %dl, (%rbp,%rsi,1)
    cmpb $83, %dl
    jne .LminMovesnot_start
    movl %esi, %r10d
.LminMovesnot_start:
    cmpb $76, %dl
    jne .LminMovesnot_litter
    movl %r9d, %ecx
    movl $1, %edi
    shll %cl, %edi
    movl %edi, (%rbx,%rsi,4)
    incl %r9d
.LminMovesnot_litter:
    incl %r11d
    jmp .LminMovescol
.LminMovesnext_row:
    incl %r8d
    jmp .LminMovesrow
.LminMovesparsed:
    testl %r9d, %r9d
    jz .LminMovesret_zero
    movl $1, %r15d
    movl %r9d, %ecx
    shll %cl, %r15d  # 满掩码
    decl %r15d
    movl 40(%rsp), %r13d
    imull 20(%rsp), %r13d  # 格子总数
    movl 24(%rsp), %r14d
    incl %r14d  # 能量档位数
    movl %r15d, %eax
    incl %eax
    imull %r13d, %eax
    imull %r14d, %eax
    movq %rax, 48(%rsp)  # 状态总数
    leaq moves_grid(%rip), %r12
    leaq moves_lit(%rip), %rax
    movq %rax, 32(%rsp)
    leaq moves_vis(%rip), %rbp
    movq 48(%rsp), %rcx
    xorl %eax, %eax
.LminMovesclr_vis:
    cmpq %rcx, %rax
    jge .LminMovesvis_done
    movb $0, (%rbp,%rax,1)
    incq %rax
    jmp .LminMovesclr_vis
.LminMovesvis_done:
    leaq moves_q(%rip), %rbx
    movl %r10d, %eax
    imull %r14d, %eax
    addl 24(%rsp), %eax
    movb $1, (%rbp,%rax,1)
    movl %eax, (%rbx)
    movl $0, (%rsp)  # head
    movl $1, 4(%rsp)  # tail
    movl $0, 8(%rsp)  # distance
    movl $1, 12(%rsp)  # 当前层剩余
    movl $0, 16(%rsp)  # 下一层数量
.LminMoveslevel_loop:
    movl (%rsp), %eax
    cmpl 4(%rsp), %eax
    jge .LminMovesfail
.LminMovesstate_loop:
    cmpl $0, 12(%rsp)
    jle .LminMoveslevel_done
    movl (%rsp), %eax
    movl (%rbx,%rax,4), %r10d
    incl %eax
    movl %eax, (%rsp)
    decl 12(%rsp)
    movl %r10d, %eax
    xorl %edx, %edx
    divl %r14d
    movl %edx, %r11d  # 剩余能量
    xorl %edx, %edx
    divl %r13d
    movl %eax, %r8d  # 掩码
    movl %edx, %r9d  # 位置
    cmpl %r15d, %r8d
    je .LminMovessuccess
    testl %r11d, %r11d
    jz .LminMovesstate_loop
    movl %r9d, %eax
    xorl %edx, %edx
    divl 20(%rsp)
    movl %eax, 28(%rsp)  # row
    movl %edx, %ecx  # col
    testl %ecx, %ecx
    jz .LminMovesno_left
    movl %r9d, %edi
    decl %edi
    movzbl (%r12,%rdi,1), %eax
    cmpb $88, %al
    je .LminMovesmacro_TRYNP_1skip
    movl %r11d, %esi
    decl %esi
    cmpb $82, %al
    jne .LminMovesmacro_TRYNP_1not_r
    movl 24(%rsp), %esi  # 充电格恢复满能量
.LminMovesmacro_TRYNP_1not_r:
    movl %r8d, %ecx
    cmpb $76, %al
    jne .LminMovesmacro_TRYNP_1not_l
    movq 32(%rsp), %r10
    orl (%r10,%rdi,4), %ecx
.LminMovesmacro_TRYNP_1not_l:
    movl %ecx, %eax
    imull %r13d, %eax
    addl %edi, %eax
    imull %r14d, %eax
    addl %esi, %eax
    cmpb $0, (%rbp,%rax,1)
    jne .LminMovesmacro_TRYNP_1skip
    movb $1, (%rbp,%rax,1)
    movl 4(%rsp), %edx
    movl %eax, (%rbx,%rdx,4)
    incl %edx
    movl %edx, 4(%rsp)
    incl 16(%rsp)
.LminMovesmacro_TRYNP_1skip:
.LminMovesno_left:
    movl %ecx, %edx
    incl %edx
    cmpl 20(%rsp), %edx
    jge .LminMovesno_right
    movl %r9d, %edi
    incl %edi
    movzbl (%r12,%rdi,1), %eax
    cmpb $88, %al
    je .LminMovesmacro_TRYNP_2skip
    movl %r11d, %esi
    decl %esi
    cmpb $82, %al
    jne .LminMovesmacro_TRYNP_2not_r
    movl 24(%rsp), %esi  # 充电格恢复满能量
.LminMovesmacro_TRYNP_2not_r:
    movl %r8d, %ecx
    cmpb $76, %al
    jne .LminMovesmacro_TRYNP_2not_l
    movq 32(%rsp), %r10
    orl (%r10,%rdi,4), %ecx
.LminMovesmacro_TRYNP_2not_l:
    movl %ecx, %eax
    imull %r13d, %eax
    addl %edi, %eax
    imull %r14d, %eax
    addl %esi, %eax
    cmpb $0, (%rbp,%rax,1)
    jne .LminMovesmacro_TRYNP_2skip
    movb $1, (%rbp,%rax,1)
    movl 4(%rsp), %edx
    movl %eax, (%rbx,%rdx,4)
    incl %edx
    movl %edx, 4(%rsp)
    incl 16(%rsp)
.LminMovesmacro_TRYNP_2skip:
.LminMovesno_right:
    cmpl $0, 28(%rsp)
    jle .LminMovesno_up
    movl %r9d, %edi
    subl 20(%rsp), %edi
    movzbl (%r12,%rdi,1), %eax
    cmpb $88, %al
    je .LminMovesmacro_TRYNP_3skip
    movl %r11d, %esi
    decl %esi
    cmpb $82, %al
    jne .LminMovesmacro_TRYNP_3not_r
    movl 24(%rsp), %esi  # 充电格恢复满能量
.LminMovesmacro_TRYNP_3not_r:
    movl %r8d, %ecx
    cmpb $76, %al
    jne .LminMovesmacro_TRYNP_3not_l
    movq 32(%rsp), %r10
    orl (%r10,%rdi,4), %ecx
.LminMovesmacro_TRYNP_3not_l:
    movl %ecx, %eax
    imull %r13d, %eax
    addl %edi, %eax
    imull %r14d, %eax
    addl %esi, %eax
    cmpb $0, (%rbp,%rax,1)
    jne .LminMovesmacro_TRYNP_3skip
    movb $1, (%rbp,%rax,1)
    movl 4(%rsp), %edx
    movl %eax, (%rbx,%rdx,4)
    incl %edx
    movl %edx, 4(%rsp)
    incl 16(%rsp)
.LminMovesmacro_TRYNP_3skip:
.LminMovesno_up:
    movl 28(%rsp), %eax
    incl %eax
    cmpl 40(%rsp), %eax
    jge .LminMovesno_down
    movl %r9d, %edi
    addl 20(%rsp), %edi
    movzbl (%r12,%rdi,1), %eax
    cmpb $88, %al
    je .LminMovesmacro_TRYNP_4skip
    movl %r11d, %esi
    decl %esi
    cmpb $82, %al
    jne .LminMovesmacro_TRYNP_4not_r
    movl 24(%rsp), %esi  # 充电格恢复满能量
.LminMovesmacro_TRYNP_4not_r:
    movl %r8d, %ecx
    cmpb $76, %al
    jne .LminMovesmacro_TRYNP_4not_l
    movq 32(%rsp), %r10
    orl (%r10,%rdi,4), %ecx
.LminMovesmacro_TRYNP_4not_l:
    movl %ecx, %eax
    imull %r13d, %eax
    addl %edi, %eax
    imull %r14d, %eax
    addl %esi, %eax
    cmpb $0, (%rbp,%rax,1)
    jne .LminMovesmacro_TRYNP_4skip
    movb $1, (%rbp,%rax,1)
    movl 4(%rsp), %edx
    movl %eax, (%rbx,%rdx,4)
    incl %edx
    movl %edx, 4(%rsp)
    incl 16(%rsp)
.LminMovesmacro_TRYNP_4skip:
.LminMovesno_down:
    jmp .LminMovesstate_loop
.LminMoveslevel_done:
    movl 16(%rsp), %eax
    testl %eax, %eax
    jz .LminMovesfail
    incl 8(%rsp)
    movl %eax, 12(%rsp)
    movl $0, 16(%rsp)
    jmp .LminMoveslevel_loop
.LminMovessuccess:
    movl 8(%rsp), %eax
    jmp .LminMovesdone
.LminMovesfail:
    movl $-1, %eax
    jmp .LminMovesdone
.LminMovesret_zero:
    xorl %eax, %eax
.LminMovesdone:
    addq $64, %rsp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    popq %rbp
    ret
    .section .note.GNU-stack,"",@progbits

