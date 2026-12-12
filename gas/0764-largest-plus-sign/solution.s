# LeetCode 764. Largest Plus Sign
# int orderOfLargestPlusSign(int n, int **mines, int minesSize, int *minesColSize)
#
# 单数组做法：val 初始为 1，雷格置 0。
# 1) 逐行从左累加连续空格长度 -> val = 左侧臂长
# 2) 逐行从右扫，维护当前连续空格计数 r，val = min(val, r) -> 水平臂长
# 3) 逐列从上扫，维护计数，val = min(val, c)
# 4) 逐列从下扫，val = min(val, b)
# 因为 min 不会把空格变成 0，后续扫描的「是否雷」判断始终成立。全局最大即答案。
#
# System V AMD64 ABI: rdi = n, rsi = mines, edx = minesSize, rcx = minesColSize

    .text
    .globl  orderOfLargestPlusSign
    .type   orderOfLargestPlusSign, @function
orderOfLargestPlusSign:
    pushq   %rbx
    pushq   %rbp
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15

    movl    %edi, %r12d             # n
    movl    %edx, %r13d             # 雷数
    movq    %rsi, %r14              # mines
    leaq    ps_val(%rip), %rbx
    movl    %r12d, %eax
    imull   %r12d, %eax
    movl    %eax, %r15d             # n*n

    movq    %rbx, %rdi
    movl    $1, %eax
    movl    %r15d, %ecx
    cld
    rep stosl

    xorl    %ecx, %ecx
.Lps_mines:
    cmpl    %r13d, %ecx
    jge     .Lps_pass_a
    movslq  %ecx, %rax
    movq    (%r14,%rax,8), %rsi
    movl    (%rsi), %eax
    imull   %r12d, %eax
    addl    4(%rsi), %eax
    movl    $0, (%rbx,%rax,4)
    incl    %ecx
    jmp     .Lps_mines

# ---------- A: 行内从左累加 ----------
.Lps_pass_a:
    xorl    %r8d, %r8d
.Lps_pa_row:
    cmpl    %r12d, %r8d
    jge     .Lps_pass_b
    movl    %r8d, %eax
    imull   %r12d, %eax
    incl    %eax
    movl    $1, %ecx
.Lps_pa_col:
    cmpl    %r12d, %ecx
    jge     .Lps_pa_next
    movslq  %eax, %rdx
    cmpl    $0, (%rbx,%rdx,4)
    je      .Lps_pa_skip
    movl    -4(%rbx,%rdx,4), %esi
    incl    %esi
    movl    %esi, (%rbx,%rdx,4)
.Lps_pa_skip:
    incl    %eax
    incl    %ecx
    jmp     .Lps_pa_col
.Lps_pa_next:
    incl    %r8d
    jmp     .Lps_pa_row

# ---------- B: 行内从右扫，取 min ----------
.Lps_pass_b:
    xorl    %r8d, %r8d
.Lps_pb_row:
    cmpl    %r12d, %r8d
    jge     .Lps_pass_c
    movl    %r8d, %eax
    imull   %r12d, %eax
    addl    %r12d, %eax
    decl    %eax
    xorl    %ebp, %ebp              # 右侧连续空格计数
    xorl    %ecx, %ecx
.Lps_pb_col:
    cmpl    %r12d, %ecx
    jge     .Lps_pb_next
    movslq  %eax, %rdx
    cmpl    $0, (%rbx,%rdx,4)
    jne     .Lps_pb_free
    xorl    %ebp, %ebp
    jmp     .Lps_pb_skip
.Lps_pb_free:
    incl    %ebp
    cmpl    (%rbx,%rdx,4), %ebp
    jge     .Lps_pb_skip
    movl    %ebp, (%rbx,%rdx,4)
.Lps_pb_skip:
    decl    %eax
    incl    %ecx
    jmp     .Lps_pb_col
.Lps_pb_next:
    incl    %r8d
    jmp     .Lps_pb_row

# ---------- C: 列内从上扫 ----------
.Lps_pass_c:
    xorl    %r8d, %r8d              # 列号
.Lps_pc_col:
    cmpl    %r12d, %r8d
    jge     .Lps_pass_d
    movl    %r8d, %eax              # idx = 0*n + j
    xorl    %ebp, %ebp
    xorl    %ecx, %ecx
.Lps_pc_row:
    cmpl    %r12d, %ecx
    jge     .Lps_pc_next
    movslq  %eax, %rdx
    cmpl    $0, (%rbx,%rdx,4)
    jne     .Lps_pc_free
    xorl    %ebp, %ebp
    jmp     .Lps_pc_skip
.Lps_pc_free:
    incl    %ebp
    cmpl    (%rbx,%rdx,4), %ebp
    jge     .Lps_pc_skip
    movl    %ebp, (%rbx,%rdx,4)
.Lps_pc_skip:
    addl    %r12d, %eax
    incl    %ecx
    jmp     .Lps_pc_row
.Lps_pc_next:
    incl    %r8d
    jmp     .Lps_pc_col

# ---------- D: 列内从下扫 ----------
.Lps_pass_d:
    xorl    %r8d, %r8d
.Lps_pd_col:
    cmpl    %r12d, %r8d
    jge     .Lps_max
    movl    %r12d, %eax
    subl    $1, %eax
    imull   %r12d, %eax
    addl    %r8d, %eax
    xorl    %ebp, %ebp
    xorl    %ecx, %ecx
.Lps_pd_row:
    cmpl    %r12d, %ecx
    jge     .Lps_pd_next
    movslq  %eax, %rdx
    cmpl    $0, (%rbx,%rdx,4)
    jne     .Lps_pd_free
    xorl    %ebp, %ebp
    jmp     .Lps_pd_skip
.Lps_pd_free:
    incl    %ebp
    cmpl    (%rbx,%rdx,4), %ebp
    jge     .Lps_pd_skip
    movl    %ebp, (%rbx,%rdx,4)
.Lps_pd_skip:
    subl    %r12d, %eax
    incl    %ecx
    jmp     .Lps_pd_row
.Lps_pd_next:
    incl    %r8d
    jmp     .Lps_pd_col

.Lps_max:
    xorl    %eax, %eax
    xorl    %ecx, %ecx
.Lps_mloop:
    cmpl    %r15d, %ecx
    jge     .Lps_done
    movl    (%rbx,%rcx,4), %edx
    cmpl    %eax, %edx
    jle     .Lps_mnext
    movl    %edx, %eax
.Lps_mnext:
    incl    %ecx
    jmp     .Lps_mloop
.Lps_done:
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbp
    popq    %rbx
    ret
    .size   orderOfLargestPlusSign, .-orderOfLargestPlusSign

    .bss
    .align  4
ps_val:
    .zero   1000000

    .section .note.GNU-stack,"",@progbits
