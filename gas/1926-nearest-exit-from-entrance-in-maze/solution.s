# LeetCode 1926. Nearest Exit from Entrance in Maze
# int nearestExit(char **maze, int mazeSize, int *mazeColSize,
#                 int *entrance, int entranceSize)
# 从入口做 BFS。队列中保存编码后的格子 (r * cols + c) 与步数，
# 第一次到达边界上的空格即为最近出口（入口本身不算出口）。
#
# System V AMD64 ABI:
#   rdi = maze, esi = mazeSize, rdx = mazeColSize, rcx = entrance, r8d = entranceSize

    .text
    .globl  nearestExit
    .type   nearestExit, @function
nearestExit:
    pushq   %rbx
    pushq   %rbp
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15

    movq    %rdi, %rbx              # maze
    movl    %esi, %r12d             # rows
    movl    (%rdx), %r13d           # cols
    movl    (%rcx), %r14d           # 入口行
    movl    4(%rcx), %r15d          # 入口列

    # 清空 visited[0 .. rows*cols-1]
    movl    %r12d, %eax
    imull   %r13d, %eax
    leaq    visited(%rip), %rdi
    xorl    %ecx, %ecx
.Lne_zero_visited:
    cmpl    %eax, %ecx
    jge     .Lne_visited_ready
    movb    $0, (%rdi,%rcx)
    incl    %ecx
    jmp     .Lne_zero_visited
.Lne_visited_ready:

    movl    %r14d, %eax
    imull   %r13d, %eax
    addl    %r15d, %eax             # pos = r * cols + c

    leaq    qpos(%rip), %rdi
    movl    %eax, (%rdi)
    leaq    qdist(%rip), %rdi
    movl    $0, (%rdi)
    leaq    visited(%rip), %rdi
    movb    $1, (%rdi,%rax)

    xorl    %r8d, %r8d              # head
    movl    $1, %r9d                # tail

.Lne_bfs:
    cmpl    %r9d, %r8d
    jge     .Lne_no_exit

    leaq    qpos(%rip), %rdi
    movl    (%rdi,%r8,4), %eax
    leaq    qdist(%rip), %rdi
    movl    (%rdi,%r8,4), %r10d     # 当前步数
    incl    %r8d

    # 解码 pos -> (r, c)
    xorl    %edx, %edx
    movl    %r13d, %ecx
    divl    %ecx
    movl    %eax, %r11d             # r
    movl    %edx, %ebp              # c

    # 非入口且位于边界：找到出口
    testl   %r10d, %r10d
    jz      .Lne_expand
    testl   %r11d, %r11d
    jz      .Lne_found
    movl    %r12d, %eax
    decl    %eax
    cmpl    %eax, %r11d
    je      .Lne_found
    testl   %ebp, %ebp
    jz      .Lne_found
    movl    %r13d, %eax
    decl    %eax
    cmpl    %eax, %ebp
    je      .Lne_found

.Lne_expand:
    xorl    %r15d, %r15d            # 方向下标
.Lne_dir_loop:
    cmpl    $4, %r15d
    jge     .Lne_bfs
    leaq    dir_r(%rip), %rsi
    movsbl  (%rsi,%r15), %eax
    addl    %r11d, %eax             # nr
    leaq    dir_c(%rip), %rsi
    movsbl  (%rsi,%r15), %edx
    addl    %ebp, %edx              # nc

    testl   %eax, %eax
    js      .Lne_next_dir
    cmpl    %r12d, %eax
    jge     .Lne_next_dir
    testl   %edx, %edx
    js      .Lne_next_dir
    cmpl    %r13d, %edx
    jge     .Lne_next_dir

    movq    (%rbx,%rax,8), %rcx
    cmpb    $46, (%rcx,%rdx)        # '.'
    jne     .Lne_next_dir

    movl    %eax, %ecx
    imull   %r13d, %ecx
    addl    %edx, %ecx              # 邻居编码
    leaq    visited(%rip), %rdi
    cmpb    $0, (%rdi,%rcx)
    jne     .Lne_next_dir
    movb    $1, (%rdi,%rcx)

    leaq    qpos(%rip), %rdi
    movl    %ecx, (%rdi,%r9,4)
    leaq    qdist(%rip), %rdi
    movl    %r10d, %r14d
    incl    %r14d
    movl    %r14d, (%rdi,%r9,4)
    incl    %r9d

.Lne_next_dir:
    incl    %r15d
    jmp     .Lne_dir_loop

.Lne_found:
    movl    %r10d, %eax
    jmp     .Lne_done
.Lne_no_exit:
    movl    $-1, %eax
.Lne_done:
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbp
    popq    %rbx
    ret
    .size   nearestExit, .-nearestExit

    .bss
    .align  4
qpos:
    .zero   80000
qdist:
    .zero   80000
visited:
    .zero   20000

    .section .rodata
dir_r:
    .byte   -1, 1, 0, 0
dir_c:
    .byte   0, 0, -1, 1

    .section .note.GNU-stack,"",@progbits