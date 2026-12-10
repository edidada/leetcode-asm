# LeetCode 1824. Minimum Sideway Jumps
# int minSideJumps(int *obstacles, int obstaclesSize)
# 三车道 DP。dp[lane] 表示到达当前位置该车道的最少侧跳次数。
# 遇到障碍先把该车道置为 INF，再允许在未阻塞车道上做至多两次侧跳松弛。
#
# System V AMD64 ABI: rdi = obstacles, esi = obstaclesSize

    .text
    .globl  minSideJumps
    .type   minSideJumps, @function
minSideJumps:
    pushq   %rbx
    subq    $32, %rsp
    movl    $1, (%rsp)              # lane 1 需要一次侧跳
    movl    $0, 4(%rsp)             # 起点在 lane 2
    movl    $1, 8(%rsp)
    movq    %rdi, %r11              # obstacles
    movl    $1, %ebx                # 从位置 1 开始

.Lsj_loop:
    cmpl    %esi, %ebx
    jge     .Lsj_done
    movl    (%r11,%rbx,4), %eax     # 障碍所在车道（1..3，0 表示无）
    movl    $-1, %r8d               # 被阻塞车道下标
    testl   %eax, %eax
    jz      .Lsj_relax_start
    leal    -1(%rax), %r8d
    movl    $0x3f3f3f3f, %ecx
    movl    %ecx, (%rsp,%r8,4)

.Lsj_relax_start:
    movl    $2, %ecx                # 两次松弛足以覆盖三条车道
.Lsj_pass:
    movl    (%rsp), %eax
    cmpl    4(%rsp), %eax
    jle     .Lsj_m1
    movl    4(%rsp), %eax
.Lsj_m1:
    cmpl    8(%rsp), %eax
    jle     .Lsj_m2
    movl    8(%rsp), %eax
.Lsj_m2:
    incl    %eax                    # 侧跳一次

    testl   %r8d, %r8d
    jz      .Lsj_u1
    cmpl    (%rsp), %eax
    jge     .Lsj_u1
    movl    %eax, (%rsp)
.Lsj_u1:
    cmpl    $1, %r8d
    je      .Lsj_u2
    cmpl    4(%rsp), %eax
    jge     .Lsj_u2
    movl    %eax, 4(%rsp)
.Lsj_u2:
    cmpl    $2, %r8d
    je      .Lsj_u3
    cmpl    8(%rsp), %eax
    jge     .Lsj_u3
    movl    %eax, 8(%rsp)
.Lsj_u3:
    decl    %ecx
    jnz     .Lsj_pass

    incl    %ebx
    jmp     .Lsj_loop

.Lsj_done:
    movl    (%rsp), %eax
    cmpl    4(%rsp), %eax
    jle     .Lsj_r1
    movl    4(%rsp), %eax
.Lsj_r1:
    cmpl    8(%rsp), %eax
    jle     .Lsj_r2
    movl    8(%rsp), %eax
.Lsj_r2:
    addq    $32, %rsp
    popq    %rbx
    ret
    .size   minSideJumps, .-minSideJumps

    .section .note.GNU-stack,"",@progbits