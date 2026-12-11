# LeetCode 2400. Number of Ways to Reach a Position After Exactly k Steps
# int numberOfWays(int startPos, int endPos, int k)
# 在 [startPos-k, startPos+k] 上做滚动 DP，每步由左右相邻位置转移而来，
# 结果取模 1e9+7。
#
# System V AMD64 ABI: edi = startPos, esi = endPos, edx = k, 返回值 eax

    .text
    .globl  numberOfWays
    .type   numberOfWays, @function
numberOfWays:
    pushq   %rbx
    pushq   %rbp
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15

    movl    %edx, %r12d             # k
    movl    %edi, %r13d             # startPos
    movl    %esi, %r14d             # endPos

    # 数组长度 2k+1，下标 i 表示位置 startPos-k+i
    leal    1(%r12,%r12), %r15d

    leaq    nw_cur(%rip), %rbx
    leaq    nw_next(%rip), %rbp

    # 清零当前层
    xorl    %ecx, %ecx
.Lnw_zero:
    cmpl    %r15d, %ecx
    jge     .Lnw_set_start
    movl    $0, (%rbx,%rcx,4)
    incl    %ecx
    jmp     .Lnw_zero

.Lnw_set_start:
    movl    $1, (%rbx,%r12,4)       # 起点

    movl    $1, %r9d                # 当前步数
.Lnw_step_loop:
    cmpl    %r12d, %r9d
    jg      .Lnw_finish

    # 清零下一层
    xorl    %ecx, %ecx
.Lnw_clear_next:
    cmpl    %r15d, %ecx
    jge     .Lnw_spread
    movl    $0, (%rbp,%rcx,4)
    incl    %ecx
    jmp     .Lnw_clear_next

.Lnw_spread:
    xorl    %ecx, %ecx
.Lnw_spread_loop:
    cmpl    %r15d, %ecx
    jge     .Lnw_next_step
    movl    (%rbx,%rcx,4), %eax
    testl   %eax, %eax
    jz      .Lnw_spread_next

    # 向左一步
    testl   %ecx, %ecx
    jz      .Lnw_no_left
    movl    -4(%rbp,%rcx,4), %edx
    addl    %eax, %edx
    cmpl    $1000000007, %edx
    jb      .Lnw_left_ok
    subl    $1000000007, %edx
.Lnw_left_ok:
    movl    %edx, -4(%rbp,%rcx,4)
.Lnw_no_left:
    # 向右一步
    leal    1(%rcx), %edx
    cmpl    %r15d, %edx
    jge     .Lnw_spread_next
    movl    4(%rbp,%rcx,4), %edi
    addl    %eax, %edi
    cmpl    $1000000007, %edi
    jb      .Lnw_right_ok
    subl    $1000000007, %edi
.Lnw_right_ok:
    movl    %edi, 4(%rbp,%rcx,4)

.Lnw_spread_next:
    incl    %ecx
    jmp     .Lnw_spread_loop

.Lnw_next_step:
    # 交换当前层与下一层
    movq    %rbx, %rax
    movq    %rbp, %rbx
    movq    %rax, %rbp
    incl    %r9d
    jmp     .Lnw_step_loop

.Lnw_finish:
    # 目标下标 = k + endPos - startPos
    movl    %r14d, %eax
    subl    %r13d, %eax
    addl    %r12d, %eax
    js      .Lnw_out_of_range
    movl    %r12d, %ecx
    addl    %ecx, %ecx
    cmpl    %ecx, %eax
    jg      .Lnw_out_of_range
    movl    (%rbx,%rax,4), %eax
    jmp     .Lnw_ret
.Lnw_out_of_range:
    xorl    %eax, %eax

.Lnw_ret:
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbp
    popq    %rbx
    ret
    .size   numberOfWays, .-numberOfWays

    .bss
    .align  8
nw_cur:
    .zero   8012
nw_next:
    .zero   8012

    .section .note.GNU-stack,"",@progbits