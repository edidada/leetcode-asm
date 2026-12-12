# LeetCode 3154. Find Number of Ways to Reach the K-th Stair
# int waysToReachStair(int k)
# 从 1 号台阶出发。向上跳的大小依次为 2^0, 2^1, ...；向下只能走一格，
# 且不能连续向下。状态 (jump 编号, 已向下次数, 上一步是否向下) 唯一确定
# 当前位置 2^jump - down，因此可以记忆化搜索，避免重复枚举。
#
# System V AMD64 ABI: edi = k, 返回值 eax

    .text
    .globl  waysToReachStair
    .type   waysToReachStair, @function
waysToReachStair:
    pushq   %rbx
    movl    %edi, %ebx              # k
    leaq    stair_seen(%rip), %r8
    xorl    %eax, %eax
.Lwts_clr:
    cmpl    $2112, %eax
    jge     .Lwts_go
    movb    $0, (%r8,%rax)
    incl    %eax
    jmp     .Lwts_clr
.Lwts_go:
    xorl    %edi, %edi              # jump = 0
    xorl    %esi, %esi              # down = 0
    xorl    %edx, %edx              # lastDown = 0
    call    .Lstair_dfs
    popq    %rbx
    ret
    .size   waysToReachStair, .-waysToReachStair

# edi = jump 编号, esi = 已向下次数, edx = 上一步是否向下, ebx = k
# 位置 = 2^jump - down
.Lstair_dfs:
    pushq   %rbp
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15
    movl    %edi, %r12d
    movl    %esi, %r13d
    movl    %edx, %r14d
    movl    %r12d, %ecx
    movl    $1, %eax
    shlq    %cl, %rax
    subq    %r13, %rax              # pos = 2^jump - down
    movq    %rax, %r15
    leaq    1(%rbx), %rdx
    cmpq    %rdx, %r15
    jg      .Lsdfs_zero             # 超过 k+1 后无法返回
    # 记忆化索引 = (jump*33 + down)*2 + lastDown
    movl    %r12d, %eax
    imull   $66, %eax
    leal    (%rax,%r13,2), %eax
    addl    %r14d, %eax
    leaq    stair_seen(%rip), %r8
    cmpb    $0, (%r8,%rax)
    jne     .Lsdfs_cached
    xorl    %ebp, %ebp              # ans = 0
    cmpq    %rbx, %r15
    jne     .Lsdfs_no_hit
    movl    $1, %ebp                # 当前位置就是 k
.Lsdfs_no_hit:
    testl   %r14d, %r14d
    jnz     .Lsdfs_no_down
    testq   %r15, %r15
    jle     .Lsdfs_no_down
    movl    %r12d, %edi
    leal    1(%r13), %esi
    movl    $1, %edx
    call    .Lstair_dfs
    addl    %eax, %ebp
.Lsdfs_no_down:
    leal    1(%r12), %edi
    movl    %r13d, %esi
    xorl    %edx, %edx
    call    .Lstair_dfs
    addl    %eax, %ebp
    # 写入记忆表
    movl    %r12d, %eax
    imull   $66, %eax
    leal    (%rax,%r13,2), %eax
    addl    %r14d, %eax
    leaq    stair_seen(%rip), %r8
    movb    $1, (%r8,%rax)
    leaq    stair_memo(%rip), %r9
    movq    %rbp, (%r9,%rax,8)
    movl    %ebp, %eax
    jmp     .Lsdfs_finish
.Lsdfs_cached:
    leaq    stair_memo(%rip), %r9
    movq    (%r9,%rax,8), %rax
    jmp     .Lsdfs_finish
.Lsdfs_zero:
    xorl    %eax, %eax
.Lsdfs_finish:
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbp
    ret

    .bss
    .align  8
stair_memo:
    .zero   16896
stair_seen:
    .zero   2112

    .section .note.GNU-stack,"",@progbits