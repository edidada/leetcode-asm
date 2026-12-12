# LeetCode 874. Walking Robot Simulation
# int robotSim(int *commands, int commandsSize, int **obstacles,
#              int obstaclesSize, int *obstaclesColSize)
#
# 把障碍坐标打包成 (x+10000)*20001 + (y+10000) 的 64 位键并排序，
# 逐格前进时用二分判断是否撞墙，答案取过程中的最大距离平方。
#
# System V AMD64 ABI: rdi = commands, esi = commandsSize, rdx = obstacles,
#                     ecx = obstaclesSize, r8 = obstaclesColSize

    .text
# 64 位键比较器
.Lrs_cmp_q:
    movq    (%rdi), %rax
    movq    (%rsi), %rdx
    cmpq    %rdx, %rax
    jl      .Lrs_lt
    jg      .Lrs_gt
    xorl    %eax, %eax
    ret
.Lrs_lt:
    movl    $-1, %eax
    ret
.Lrs_gt:
    movl    $1, %eax
    ret

# keys_has(rdi = keys, rsi = count, rdx = key) -> eax
.Lrs_keys_has:
    xorq    %rcx, %rcx
    movq    %rsi, %r8
    decq    %r8
.Lrs_kh_loop:
    cmpq    %r8, %rcx
    jg      .Lrs_kh_no
    movq    %rcx, %rax
    addq    %r8, %rax
    sarq    $1, %rax
    cmpq    %rdx, (%rdi,%rax,8)
    jl      .Lrs_kh_lo
    jg      .Lrs_kh_hi
    movl    $1, %eax
    ret
.Lrs_kh_lo:
    leaq    1(%rax), %rcx
    jmp     .Lrs_kh_loop
.Lrs_kh_hi:
    leaq    -1(%rax), %r8
    jmp     .Lrs_kh_loop
.Lrs_kh_no:
    xorl    %eax, %eax
    ret

    .globl  robotSim
    .type   robotSim, @function
robotSim:
    pushq   %rbx
    pushq   %rbp
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15
    subq    $24, %rsp               # [rsp+8]=nx, [rsp+12]=ny

    movq    %rdi, %rbx              # commands
    movl    %esi, %r12d             # commandsSize
    movq    %rdx, %r13              # obstacles
    movl    %ecx, %r14d             # obstaclesSize

    leaq    keys(%rip), %rdi
    xorl    %ecx, %ecx
.Lrs_kb:
    cmpl    %r14d, %ecx
    jge     .Lrs_kbd
    movslq  %ecx, %rax
    movq    (%r13,%rax,8), %rsi
    movl    (%rsi), %r8d
    addl    $10000, %r8d
    imull   $20001, %r8d
    movl    4(%rsi), %r9d
    addl    $10000, %r9d
    addl    %r9d, %r8d
    movslq  %r8d, %r8
    movq    %r8, (%rdi,%rax,8)
    incl    %ecx
    jmp     .Lrs_kb
.Lrs_kbd:
    leaq    keys(%rip), %rdi
    movslq  %r14d, %rsi
    movl    $8, %edx
    leaq    .Lrs_cmp_q(%rip), %rcx
    call    qsort@PLT

    xorl    %r11d, %r11d            # 方向 0 北 1 东 2 南 3 西
    xorl    %ebp, %ebp              # x
    xorl    %r15d, %r15d            # y
    xorl    %r10d, %r10d            # 最优距离平方
    xorl    %r13d, %r13d            # 命令下标
.Lrs_cmd:
    cmpl    %r12d, %r13d
    jge     .Lrs_done
    movslq  %r13d, %rax
    movl    (%rbx,%rax,4), %eax
    cmpl    $-1, %eax
    je      .Lrs_left
    cmpl    $-2, %eax
    je      .Lrs_right
    testl   %eax, %eax
    jle     .Lrs_cnext
    movl    %eax, %r9d              # 剩余步数
.Lrs_step:
    testl   %r9d, %r9d
    jz      .Lrs_cnext
    movl    %ebp, %eax
    movl    %r15d, %edx
    testl   %r11d, %r11d
    jz      .Lrs_n
    cmpl    $1, %r11d
    je      .Lrs_e
    cmpl    $2, %r11d
    je      .Lrs_s
    decl    %eax                    # 西
    jmp     .Lrs_nxy
.Lrs_n:
    incl    %edx
    jmp     .Lrs_nxy
.Lrs_e:
    incl    %eax
    jmp     .Lrs_nxy
.Lrs_s:
    decl    %edx
.Lrs_nxy:
    movl    %eax, 8(%rsp)
    movl    %edx, 12(%rsp)
    addl    $10000, %eax
    imull   $20001, %eax
    addl    $10000, %edx
    addl    %edx, %eax
    movslq  %eax, %rdx
    leaq    keys(%rip), %rdi
    movslq  %r14d, %rsi
    call    .Lrs_keys_has
    testl   %eax, %eax
    jnz     .Lrs_cnext             # 撞墙，停在原地
    movl    8(%rsp), %eax
    movl    %eax, %ebp
    movl    12(%rsp), %eax
    movl    %eax, %r15d
    movl    %ebp, %eax
    imull   %eax, %eax
    movl    %r15d, %edx
    imull   %edx, %edx
    addl    %edx, %eax
    cmpl    %r10d, %eax
    jle     .Lrs_nbest
    movl    %eax, %r10d
.Lrs_nbest:
    decl    %r9d
    jmp     .Lrs_step
.Lrs_left:                         # -1：右转 90 度
    movl    %r11d, %eax
    incl    %eax
    andl    $3, %eax
    movl    %eax, %r11d
    jmp     .Lrs_cnext
.Lrs_right:                        # -2：左转 90 度
    movl    %r11d, %eax
    addl    $3, %eax
    andl    $3, %eax
    movl    %eax, %r11d
    jmp     .Lrs_cnext
.Lrs_cnext:
    incl    %r13d
    jmp     .Lrs_cmd
.Lrs_done:
    movl    %r10d, %eax
    addq    $24, %rsp
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbp
    popq    %rbx
    ret
    .size   robotSim, .-robotSim

    .bss
    .align  8
keys:
    .zero   80000

    .section .note.GNU-stack,"",@progbits