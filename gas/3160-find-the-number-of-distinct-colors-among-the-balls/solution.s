# LeetCode 3160. Find the Number of Distinct Colors Among the Balls
# int *queryResults(int limit, int **queries, int queriesSize,
#                   int *queriesColSize, int *returnSize)
# 用两个开放寻址哈希表分别维护 ball -> color 和 color -> 出现次数。
# 每次查询更新球颜色：旧颜色计数减一（减到 0 则不同颜色数减一），
# 新颜色计数加一（从 0 变 1 则不同颜色数加一）。
#
# System V AMD64 ABI: edi = limit, rsi = queries, edx = queriesSize,
#                     rcx = queriesColSize, r8 = returnSize

    .text
    .globl  queryResults
    .type   queryResults, @function
queryResults:
    pushq   %rbx
    pushq   %rbp
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15
    pushq   %r8                     # returnSize
    movq    %rsi, %r10              # queries
    movl    %edx, %r11d             # queriesSize
    movl    $0x9E3779B1, %edi       # 哈希乘数
    leaq    cq_ball_key(%rip), %r12
    leaq    cq_ball_val(%rip), %r13
    leaq    cq_col_key(%rip), %r14
    leaq    cq_col_val(%rip), %r15
    leaq    cq_res(%rip), %rbx
    xorl    %eax, %eax
.Lcq_clr:
    cmpl    $262144, %eax
    jge     .Lcq_clr_done
    movl    $-1, (%r12,%rax,4)
    movl    $-1, (%r14,%rax,4)
    incl    %eax
    jmp     .Lcq_clr
.Lcq_clr_done:
    xorl    %ebp, %ebp              # 不同颜色数
    xorl    %r8d, %r8d              # 查询下标
.Lcq_ql:
    cmpl    %r11d, %r8d
    jge     .Lcq_done
    movq    (%r10,%r8,8), %rsi
    movl    (%rsi), %edx            # ball
    movl    4(%rsi), %ecx           # color
    # 查找 ball 的槽位
    movl    %edx, %eax
    imull   %edi, %eax
    andl    $262143, %eax
.Lcq_pb:
    movl    (%r12,%rax,4), %esi
    cmpl    $-1, %esi
    je      .Lcq_ball_new
    cmpl    %edx, %esi
    je      .Lcq_ball_found
    incl    %eax
    andl    $262143, %eax
    jmp     .Lcq_pb
.Lcq_ball_found:
    movl    (%r13,%rax,4), %esi     # 旧颜色
    movl    %ecx, (%r13,%rax,4)     # 更新为新颜色
    movl    %ecx, %r9d              # 保存新颜色
    # 旧颜色计数减一
    movl    %esi, %eax
    imull   %edi, %eax
    andl    $262143, %eax
.Lcq_pd:
    cmpl    %esi, (%r14,%rax,4)
    je      .Lcq_dfound
    incl    %eax
    andl    $262143, %eax
    jmp     .Lcq_pd
.Lcq_dfound:
    decl    (%r15,%rax,4)
    jnz     .Lcq_inc_new
    decl    %ebp
    jmp     .Lcq_inc_new
.Lcq_ball_new:
    movl    %edx, (%r12,%rax,4)
    movl    %ecx, (%r13,%rax,4)
    movl    %ecx, %r9d
.Lcq_inc_new:
    # 新颜色计数加一
    movl    %r9d, %eax
    imull   %edi, %eax
    andl    $262143, %eax
.Lcq_pi:
    movl    (%r14,%rax,4), %esi
    cmpl    $-1, %esi
    je      .Lcq_inew
    cmpl    %r9d, %esi
    je      .Lcq_ifound
    incl    %eax
    andl    $262143, %eax
    jmp     .Lcq_pi
.Lcq_inew:
    movl    %r9d, (%r14,%rax,4)
    movl    $1, (%r15,%rax,4)
    incl    %ebp
    jmp     .Lcq_store
.Lcq_ifound:
    cmpl    $0, (%r15,%rax,4)
    jne     .Lcq_if_inc
    movl    $1, (%r15,%rax,4)
    incl    %ebp                     # 该颜色从未使用变为使用
    jmp     .Lcq_store
.Lcq_if_inc:
    incl    (%r15,%rax,4)
.Lcq_store:
    movl    %ebp, (%rbx,%r8,4)
    incl    %r8d
    jmp     .Lcq_ql
.Lcq_done:
    popq    %r8
    movl    %r11d, (%r8)
    movq    %rbx, %rax
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbp
    popq    %rbx
    ret
    .size   queryResults, .-queryResults

    .bss
    .align  4
cq_ball_key:
    .zero   1048576
cq_ball_val:
    .zero   1048576
cq_col_key:
    .zero   1048576
cq_col_val:
    .zero   1048576
cq_res:
    .zero   400020

    .section .note.GNU-stack,"",@progbits