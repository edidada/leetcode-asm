# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 1263. Minimum Push Box
    # int minPushBox(char** grid, int gridSize, int* gridColSize)
    #
    # 状态 = (箱子位置, 人位置)。人走动代价 0，推箱子代价 1 → 0-1 BFS（分层队列）。
    # 用两段队列：当前层队首出队，代价 0 的邻居塞回当前层队尾，代价 1 的塞进下一层。
    .bss
    .balign 16
dist63:
    .zero 160000 * 4
qa63:
    .zero 160000 * 4
qb63:
    .zero 160000 * 4
    .text
    .globl minPushBox
minPushBox:
    pushq %rbp
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    subq $56, %rsp
    movq %rdi, %rbx  # grid
    movl %esi, %r12d  # rows
    movl (%rdx), %r13d  # cols
    movl %r12d, (%rsp)
    movl %r13d, 4(%rsp)
    movl %r12d, %eax
    imull %r13d, %eax
    movl %eax, 20(%rsp)  # P
    # 扫描 S / T / B
    movl $0, 8(%rsp)
    movl $0, 12(%rsp)
    movl $0, 16(%rsp)
    xorl %r8d, %r8d
.LminPushBoxsr:
    cmpl %r12d, %r8d
    jge .LminPushBoxscand
    movq (%rbx,%r8,8), %rax
    xorl %r9d, %r9d
.LminPushBoxsc:
    cmpl %r13d, %r9d
    jge .LminPushBoxsrn
    movzbl (%rax,%r9,1), %ecx
    movl %r8d, %edx
    imull %r13d, %edx
    addl %r9d, %edx  # 该格一维下标
    cmpl $83, %ecx  # 'S'
    jne .LminPushBoxn1
    movl %edx, 8(%rsp)
    jmp .LminPushBoxscn
.LminPushBoxn1:
    cmpl $84, %ecx  # 'T'
    jne .LminPushBoxn2
    movl %edx, 12(%rsp)
    jmp .LminPushBoxscn
.LminPushBoxn2:
    cmpl $66, %ecx  # 'B'
    jne .LminPushBoxscn
    movl %edx, 16(%rsp)
.LminPushBoxscn:
    incl %r9d
    jmp .LminPushBoxsc
.LminPushBoxsrn:
    incl %r8d
    jmp .LminPushBoxsr
.LminPushBoxscand:
    leaq dist63(%rip), %rdi
    movl 20(%rsp), %ecx
    imull %ecx, %ecx
    movl $-1, %eax
    rep stosl
    leaq dist63(%rip), %rdi
    leaq qa63(%rip), %r14
    leaq qb63(%rip), %r15
    movl 16(%rsp), %eax
    imull 20(%rsp), %eax
    addl 8(%rsp), %eax  # 初始状态
    movslq %eax, %rcx
    movl $0, (%rdi,%rcx,4)
    movl %eax, (%r14)
    movl $1, 24(%rsp)  # 当前层长度
    movl $0, 28(%rsp)  # 下一层长度
    movl $0, 32(%rsp)  # 推箱子次数
.LminPushBoxlvl:
    movl 24(%rsp), %eax
    testl %eax, %eax
    jz .LminPushBoxfail
    xorl %r8d, %r8d  # head
.LminPushBoxh:
    cmpl 24(%rsp), %r8d
    jge .LminPushBoxlvldone
    movl (%r14,%r8,4), %ecx  # 状态
    incl %r8d
    movl %ecx, %eax
    xorl %edx, %edx
    divl 20(%rsp)  # eax=box, edx=player
    movl %eax, 36(%rsp)
    movl %edx, 40(%rsp)
    movl 36(%rsp), %eax
    cmpl 12(%rsp), %eax  # 箱子是否已在目标（起点即目标）
    je .LminPushBoxzero
    xorl %edx, %edx
    divl %r13d
    movl %eax, %r10d  # br
    movl %edx, %r11d  # bc
    movl 40(%rsp), %eax
    xorl %edx, %edx
    divl %r13d
    movl %eax, %ebp  # pr
    movl %edx, %ecx  # pc
    movl %ecx, %r9d
    addl $0, %r9d  # npc
    movl %ebp, %eax
    addl $-1, %eax  # npr
    testl %eax, %eax
    js .LminPushBoxmacro_MOVE_DIR_1skip
    cmpl %r12d, %eax
    jge .LminPushBoxmacro_MOVE_DIR_1skip
    testl %r9d, %r9d
    js .LminPushBoxmacro_MOVE_DIR_1skip
    cmpl %r13d, %r9d
    jge .LminPushBoxmacro_MOVE_DIR_1skip
    movslq %eax, %rsi
    movq (%rbx,%rsi,8), %rsi
    movslq %r9d, %rdx
    cmpb $35, (%rsi,%rdx,1)  # '#'
    je .LminPushBoxmacro_MOVE_DIR_1skip
    cmpl %r10d, %eax
    jne .LminPushBoxmacro_MOVE_DIR_1free
    cmpl %r11d, %r9d
    jne .LminPushBoxmacro_MOVE_DIR_1free
    # ---- 推箱子
    movl %r10d, %eax
    addl $-1, %eax
    testl %eax, %eax
    js .LminPushBoxmacro_MOVE_DIR_1skip
    cmpl %r12d, %eax
    jge .LminPushBoxmacro_MOVE_DIR_1skip
    movl %r11d, %edx
    addl $0, %edx
    testl %edx, %edx
    js .LminPushBoxmacro_MOVE_DIR_1skip
    cmpl %r13d, %edx
    jge .LminPushBoxmacro_MOVE_DIR_1skip
    movslq %eax, %rsi
    movq (%rbx,%rsi,8), %rsi
    movslq %edx, %rdx
    cmpb $35, (%rsi,%rdx,1)
    je .LminPushBoxmacro_MOVE_DIR_1skip
    imull %r13d, %eax
    addl %edx, %eax  # 新箱子位置
    movl %eax, 44(%rsp)
    imull 20(%rsp), %eax  # * P
    addl 36(%rsp), %eax  # + 原箱子位置（人站到箱子处）
    # 命中目标？
    movl 44(%rsp), %edx
    cmpl 12(%rsp), %edx
    je .LminPushBoxmacro_MOVE_DIR_1hit
    cmpl $-1, (%rdi,%rax,4)
    jne .LminPushBoxmacro_MOVE_DIR_1skip
    movl $0, (%rdi,%rax,4)
    movl 28(%rsp), %ecx
    movl %eax, (%r15,%rcx,4)
    incl %ecx
    movl %ecx, 28(%rsp)
    jmp .LminPushBoxmacro_MOVE_DIR_1skip
.LminPushBoxmacro_MOVE_DIR_1hit:
    movl 32(%rsp), %eax
    incl %eax
    addq $56, %rsp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    popq %rbp
    ret
.LminPushBoxmacro_MOVE_DIR_1free:
    imull %r13d, %eax
    addl %r9d, %eax  # 人的新位置
    movl 36(%rsp), %edx
    imull 20(%rsp), %edx
    addl %edx, %eax  # 新状态
    cmpl $-1, (%rdi,%rax,4)
    jne .LminPushBoxmacro_MOVE_DIR_1skip
    movl $0, (%rdi,%rax,4)
    movl 24(%rsp), %edx
    movl %eax, (%r14,%rdx,4)
    incl %edx
    movl %edx, 24(%rsp)
.LminPushBoxmacro_MOVE_DIR_1skip:
    movl %ecx, %r9d
    addl $0, %r9d  # npc
    movl %ebp, %eax
    addl $1, %eax  # npr
    testl %eax, %eax
    js .LminPushBoxmacro_MOVE_DIR_2skip
    cmpl %r12d, %eax
    jge .LminPushBoxmacro_MOVE_DIR_2skip
    testl %r9d, %r9d
    js .LminPushBoxmacro_MOVE_DIR_2skip
    cmpl %r13d, %r9d
    jge .LminPushBoxmacro_MOVE_DIR_2skip
    movslq %eax, %rsi
    movq (%rbx,%rsi,8), %rsi
    movslq %r9d, %rdx
    cmpb $35, (%rsi,%rdx,1)  # '#'
    je .LminPushBoxmacro_MOVE_DIR_2skip
    cmpl %r10d, %eax
    jne .LminPushBoxmacro_MOVE_DIR_2free
    cmpl %r11d, %r9d
    jne .LminPushBoxmacro_MOVE_DIR_2free
    # ---- 推箱子
    movl %r10d, %eax
    addl $1, %eax
    testl %eax, %eax
    js .LminPushBoxmacro_MOVE_DIR_2skip
    cmpl %r12d, %eax
    jge .LminPushBoxmacro_MOVE_DIR_2skip
    movl %r11d, %edx
    addl $0, %edx
    testl %edx, %edx
    js .LminPushBoxmacro_MOVE_DIR_2skip
    cmpl %r13d, %edx
    jge .LminPushBoxmacro_MOVE_DIR_2skip
    movslq %eax, %rsi
    movq (%rbx,%rsi,8), %rsi
    movslq %edx, %rdx
    cmpb $35, (%rsi,%rdx,1)
    je .LminPushBoxmacro_MOVE_DIR_2skip
    imull %r13d, %eax
    addl %edx, %eax  # 新箱子位置
    movl %eax, 44(%rsp)
    imull 20(%rsp), %eax  # * P
    addl 36(%rsp), %eax  # + 原箱子位置（人站到箱子处）
    # 命中目标？
    movl 44(%rsp), %edx
    cmpl 12(%rsp), %edx
    je .LminPushBoxmacro_MOVE_DIR_2hit
    cmpl $-1, (%rdi,%rax,4)
    jne .LminPushBoxmacro_MOVE_DIR_2skip
    movl $0, (%rdi,%rax,4)
    movl 28(%rsp), %ecx
    movl %eax, (%r15,%rcx,4)
    incl %ecx
    movl %ecx, 28(%rsp)
    jmp .LminPushBoxmacro_MOVE_DIR_2skip
.LminPushBoxmacro_MOVE_DIR_2hit:
    movl 32(%rsp), %eax
    incl %eax
    addq $56, %rsp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    popq %rbp
    ret
.LminPushBoxmacro_MOVE_DIR_2free:
    imull %r13d, %eax
    addl %r9d, %eax  # 人的新位置
    movl 36(%rsp), %edx
    imull 20(%rsp), %edx
    addl %edx, %eax  # 新状态
    cmpl $-1, (%rdi,%rax,4)
    jne .LminPushBoxmacro_MOVE_DIR_2skip
    movl $0, (%rdi,%rax,4)
    movl 24(%rsp), %edx
    movl %eax, (%r14,%rdx,4)
    incl %edx
    movl %edx, 24(%rsp)
.LminPushBoxmacro_MOVE_DIR_2skip:
    movl %ecx, %r9d
    addl $-1, %r9d  # npc
    movl %ebp, %eax
    addl $0, %eax  # npr
    testl %eax, %eax
    js .LminPushBoxmacro_MOVE_DIR_3skip
    cmpl %r12d, %eax
    jge .LminPushBoxmacro_MOVE_DIR_3skip
    testl %r9d, %r9d
    js .LminPushBoxmacro_MOVE_DIR_3skip
    cmpl %r13d, %r9d
    jge .LminPushBoxmacro_MOVE_DIR_3skip
    movslq %eax, %rsi
    movq (%rbx,%rsi,8), %rsi
    movslq %r9d, %rdx
    cmpb $35, (%rsi,%rdx,1)  # '#'
    je .LminPushBoxmacro_MOVE_DIR_3skip
    cmpl %r10d, %eax
    jne .LminPushBoxmacro_MOVE_DIR_3free
    cmpl %r11d, %r9d
    jne .LminPushBoxmacro_MOVE_DIR_3free
    # ---- 推箱子
    movl %r10d, %eax
    addl $0, %eax
    testl %eax, %eax
    js .LminPushBoxmacro_MOVE_DIR_3skip
    cmpl %r12d, %eax
    jge .LminPushBoxmacro_MOVE_DIR_3skip
    movl %r11d, %edx
    addl $-1, %edx
    testl %edx, %edx
    js .LminPushBoxmacro_MOVE_DIR_3skip
    cmpl %r13d, %edx
    jge .LminPushBoxmacro_MOVE_DIR_3skip
    movslq %eax, %rsi
    movq (%rbx,%rsi,8), %rsi
    movslq %edx, %rdx
    cmpb $35, (%rsi,%rdx,1)
    je .LminPushBoxmacro_MOVE_DIR_3skip
    imull %r13d, %eax
    addl %edx, %eax  # 新箱子位置
    movl %eax, 44(%rsp)
    imull 20(%rsp), %eax  # * P
    addl 36(%rsp), %eax  # + 原箱子位置（人站到箱子处）
    # 命中目标？
    movl 44(%rsp), %edx
    cmpl 12(%rsp), %edx
    je .LminPushBoxmacro_MOVE_DIR_3hit
    cmpl $-1, (%rdi,%rax,4)
    jne .LminPushBoxmacro_MOVE_DIR_3skip
    movl $0, (%rdi,%rax,4)
    movl 28(%rsp), %ecx
    movl %eax, (%r15,%rcx,4)
    incl %ecx
    movl %ecx, 28(%rsp)
    jmp .LminPushBoxmacro_MOVE_DIR_3skip
.LminPushBoxmacro_MOVE_DIR_3hit:
    movl 32(%rsp), %eax
    incl %eax
    addq $56, %rsp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    popq %rbp
    ret
.LminPushBoxmacro_MOVE_DIR_3free:
    imull %r13d, %eax
    addl %r9d, %eax  # 人的新位置
    movl 36(%rsp), %edx
    imull 20(%rsp), %edx
    addl %edx, %eax  # 新状态
    cmpl $-1, (%rdi,%rax,4)
    jne .LminPushBoxmacro_MOVE_DIR_3skip
    movl $0, (%rdi,%rax,4)
    movl 24(%rsp), %edx
    movl %eax, (%r14,%rdx,4)
    incl %edx
    movl %edx, 24(%rsp)
.LminPushBoxmacro_MOVE_DIR_3skip:
    movl %ecx, %r9d
    addl $1, %r9d  # npc
    movl %ebp, %eax
    addl $0, %eax  # npr
    testl %eax, %eax
    js .LminPushBoxmacro_MOVE_DIR_4skip
    cmpl %r12d, %eax
    jge .LminPushBoxmacro_MOVE_DIR_4skip
    testl %r9d, %r9d
    js .LminPushBoxmacro_MOVE_DIR_4skip
    cmpl %r13d, %r9d
    jge .LminPushBoxmacro_MOVE_DIR_4skip
    movslq %eax, %rsi
    movq (%rbx,%rsi,8), %rsi
    movslq %r9d, %rdx
    cmpb $35, (%rsi,%rdx,1)  # '#'
    je .LminPushBoxmacro_MOVE_DIR_4skip
    cmpl %r10d, %eax
    jne .LminPushBoxmacro_MOVE_DIR_4free
    cmpl %r11d, %r9d
    jne .LminPushBoxmacro_MOVE_DIR_4free
    # ---- 推箱子
    movl %r10d, %eax
    addl $0, %eax
    testl %eax, %eax
    js .LminPushBoxmacro_MOVE_DIR_4skip
    cmpl %r12d, %eax
    jge .LminPushBoxmacro_MOVE_DIR_4skip
    movl %r11d, %edx
    addl $1, %edx
    testl %edx, %edx
    js .LminPushBoxmacro_MOVE_DIR_4skip
    cmpl %r13d, %edx
    jge .LminPushBoxmacro_MOVE_DIR_4skip
    movslq %eax, %rsi
    movq (%rbx,%rsi,8), %rsi
    movslq %edx, %rdx
    cmpb $35, (%rsi,%rdx,1)
    je .LminPushBoxmacro_MOVE_DIR_4skip
    imull %r13d, %eax
    addl %edx, %eax  # 新箱子位置
    movl %eax, 44(%rsp)
    imull 20(%rsp), %eax  # * P
    addl 36(%rsp), %eax  # + 原箱子位置（人站到箱子处）
    # 命中目标？
    movl 44(%rsp), %edx
    cmpl 12(%rsp), %edx
    je .LminPushBoxmacro_MOVE_DIR_4hit
    cmpl $-1, (%rdi,%rax,4)
    jne .LminPushBoxmacro_MOVE_DIR_4skip
    movl $0, (%rdi,%rax,4)
    movl 28(%rsp), %ecx
    movl %eax, (%r15,%rcx,4)
    incl %ecx
    movl %ecx, 28(%rsp)
    jmp .LminPushBoxmacro_MOVE_DIR_4skip
.LminPushBoxmacro_MOVE_DIR_4hit:
    movl 32(%rsp), %eax
    incl %eax
    addq $56, %rsp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    popq %rbp
    ret
.LminPushBoxmacro_MOVE_DIR_4free:
    imull %r13d, %eax
    addl %r9d, %eax  # 人的新位置
    movl 36(%rsp), %edx
    imull 20(%rsp), %edx
    addl %edx, %eax  # 新状态
    cmpl $-1, (%rdi,%rax,4)
    jne .LminPushBoxmacro_MOVE_DIR_4skip
    movl $0, (%rdi,%rax,4)
    movl 24(%rsp), %edx
    movl %eax, (%r14,%rdx,4)
    incl %edx
    movl %edx, 24(%rsp)
.LminPushBoxmacro_MOVE_DIR_4skip:
    jmp .LminPushBoxh
.LminPushBoxzero:
    movl 32(%rsp), %eax
    addq $56, %rsp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    popq %rbp
    ret
.LminPushBoxlvldone:
    # 交换两层
    movl 28(%rsp), %eax
    movl %eax, 24(%rsp)
    movl $0, 28(%rsp)
    movq %r14, %rax
    movq %r15, %r14
    movq %rax, %r15
    incl 32(%rsp)
    jmp .LminPushBoxlvl
.LminPushBoxfail:
    movl $-1, %eax
    addq $56, %rsp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    popq %rbp
    ret
    .section .note.GNU-stack,"",@progbits

