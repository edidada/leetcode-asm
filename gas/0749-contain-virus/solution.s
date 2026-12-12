# LeetCode 749. Contain Virus
# int containVirus(int **isInfected, int isInfectedSize, int *isInfectedColSize)
#
# 逐日模拟：
#   1. BFS 找出所有 1 连通区域，统计每个区域「唯一接壤空格」数量；
#   2. 选接壤空格最多的区域，建墙数累加该数量，并把该区域全部标为 -1（已隔离）；
#   3. 其余区域把接壤的空格全部变成 1（夜间扩散）；
#   4. 直到没有区域为止。

    .macro  SPREAD off
    movl    \off(%r10,%rcx), %eax
    testl   %eax, %eax
    js      991f
    movslq  %eax, %rax
    cmpl    $0, (%rbp,%rax,4)
    jne     991f
    movl    $1, (%rbp,%rax,4)
991:
    .endm

    .text
    .globl  containVirus
    .type   containVirus, @function
containVirus:
    pushq   %rbp
    pushq   %rbx
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15

    movq    %rdi, %rbx              # isInfected
    movl    %esi, %r12d             # rows
    movl    (%rdx), %r13d           # cols
    movl    %r12d, %eax
    imull   %r13d, %eax
    movl    %eax, %r14d             # 总格数
    leaq    g_grid(%rip), %rbp
    leaq    g_mark(%rip), %r9
    leaq    g_nb(%rip), %r10
    leaq    g_nbtok(%rip), %r11
    leaq    g_q(%rip), %r8
    xorl    %r15d, %r15d            # 建墙总数

    # 拷贝网格
    xorl    %edi, %edi
.Lcv_cp_row:
    cmpl    %r12d, %edi
    jge     .Lcv_buildnb
    movslq  %edi, %rax
    movq    (%rbx,%rax,8), %rsi
    movl    %edi, %eax
    imull   %r13d, %eax
    xorl    %ecx, %ecx
.Lcv_cp_col:
    cmpl    %r13d, %ecx
    jge     .Lcv_cp_next
    movl    (%rsi,%rcx,4), %edx
    addl    %ecx, %eax
    movl    %edx, (%rbp,%rax,4)
    subl    %ecx, %eax
    incl    %ecx
    jmp     .Lcv_cp_col
.Lcv_cp_next:
    incl    %edi
    jmp     .Lcv_cp_row

    # 预计算四邻居表
.Lcv_buildnb:
    xorl    %edi, %edi
.Lcv_b_row:
    cmpl    %r12d, %edi
    jge     .Lcv_dayinit
    movl    %edi, %eax
    imull   %r13d, %eax
    xorl    %ecx, %ecx
.Lcv_b_col:
    cmpl    %r13d, %ecx
    jge     .Lcv_b_next
    addl    %ecx, %eax
    movl    %eax, %edx
    shll    $4, %edx
    movl    $-1, (%r10,%rdx)
    movl    $-1, 4(%r10,%rdx)
    movl    $-1, 8(%r10,%rdx)
    movl    $-1, 12(%r10,%rdx)
    testl   %edi, %edi
    jz      .Lcv_no_up
    movl    %eax, %esi
    subl    %r13d, %esi
    movl    %esi, (%r10,%rdx)
.Lcv_no_up:
    movl    %edi, %esi
    incl    %esi
    cmpl    %r12d, %esi
    jge     .Lcv_no_down
    movl    %eax, %esi
    addl    %r13d, %esi
    movl    %esi, 4(%r10,%rdx)
.Lcv_no_down:
    testl   %ecx, %ecx
    jz      .Lcv_no_left
    movl    %eax, %esi
    decl    %esi
    movl    %esi, 8(%r10,%rdx)
.Lcv_no_left:
    movl    %ecx, %esi
    incl    %esi
    cmpl    %r13d, %esi
    jge     .Lcv_no_right
    movl    %eax, %esi
    incl    %esi
    movl    %esi, 12(%r10,%rdx)
.Lcv_no_right:
    subl    %ecx, %eax
    incl    %ecx
    jmp     .Lcv_b_col
.Lcv_b_next:
    incl    %edi
    jmp     .Lcv_b_row

.Lcv_dayinit:
    leaq    g_nbcnt(%rip), %rbx
    leaq    g_cells(%rip), %r12
    leaq    g_rs(%rip), %r13
    movl    $0, g_tok(%rip)

.Lcv_day:
    incl    g_tok(%rip)
    movq    %r9, %rdi
    xorl    %eax, %eax
    movl    %r14d, %ecx
    cld
    rep stosl
    movl    $0, g_rid(%rip)
    movl    $0, g_rs(%rip)
    movl    $0, g_ctop(%rip)
    movl    $0, g_scan(%rip)
.Lcv_scan:
    movl    g_scan(%rip), %ecx
    cmpl    %r14d, %ecx
    jge     .Lcv_after_scan
    movslq  %ecx, %rax
    cmpl    $0, (%r9,%rax,4)
    jne     .Lcv_scan_next
    cmpl    $1, (%rbp,%rax,4)
    jne     .Lcv_scan_next
    incl    g_rid(%rip)
    movl    g_rid(%rip), %esi
    movslq  %esi, %rsi
    movl    g_ctop(%rip), %edi
    movl    %edi, (%r13,%rsi,4)
    movl    %edi, 4(%r13,%rsi,4)
    movl    $0, (%rbx,%rsi,4)
    movl    %esi, (%r9,%rax,4)
    movl    %ecx, (%r8)
    movl    $0, g_head(%rip)
    movl    $1, g_tail(%rip)
.Lcv_bfs:
    movl    g_head(%rip), %eax
    cmpl    g_tail(%rip), %eax
    jge     .Lcv_region_done
    movslq  %eax, %rcx
    movl    (%r8,%rcx,4), %edi
    incl    g_head(%rip)
    movl    g_ctop(%rip), %ecx
    movslq  %ecx, %rcx
    movl    %edi, (%r12,%rcx,4)
    incl    g_ctop(%rip)
    movl    %edi, %ecx
    shll    $4, %ecx
    movl    $0, g_k(%rip)
.Lcv_kloop:
    movl    g_k(%rip), %edx
    cmpl    $4, %edx
    jge     .Lcv_bfs
    leaq    (%rcx,%rdx,4), %rax
    movl    (%r10,%rax), %esi
    testl   %esi, %esi
    js      .Lcv_knext
    movslq  %esi, %rax
    cmpl    $1, (%rbp,%rax,4)
    jne     .Lcv_kfree
    cmpl    $0, (%r9,%rax,4)
    jne     .Lcv_knext
    movl    g_rid(%rip), %edi
    movl    %edi, (%r9,%rax,4)
    movl    g_tail(%rip), %edi
    movslq  %edi, %rdi
    movl    %esi, (%r8,%rdi,4)
    incl    g_tail(%rip)
    jmp     .Lcv_knext
.Lcv_kfree:
    cmpl    $0, (%rbp,%rax,4)
    jne     .Lcv_knext
    movl    g_tok(%rip), %esi
    cmpl    %esi, (%r11,%rax,4)
    jne     .Lcv_knew
    movl    g_rid(%rip), %esi
    leaq    g_nbrid(%rip), %rdi
    cmpl    %esi, (%rdi,%rax,4)
    je      .Lcv_knext
    movl    %esi, (%rdi,%rax,4)
    jmp     .Lcv_kinc
.Lcv_knew:
    movl    %esi, (%r11,%rax,4)
    movl    g_rid(%rip), %esi
    leaq    g_nbrid(%rip), %rdi
    movl    %esi, (%rdi,%rax,4)
.Lcv_kinc:
    movl    g_rid(%rip), %edi
    movslq  %edi, %rdi
    incl    (%rbx,%rdi,4)
.Lcv_knext:
    incl    g_k(%rip)
    jmp     .Lcv_kloop
.Lcv_region_done:
    movl    g_rid(%rip), %esi
    movslq  %esi, %rsi
    movl    g_ctop(%rip), %edi
    movl    %edi, 4(%r13,%rsi,4)
    jmp     .Lcv_scan_next
.Lcv_scan_next:
    incl    g_scan(%rip)
    jmp     .Lcv_scan

.Lcv_after_scan:
    movl    g_rid(%rip), %eax
    testl   %eax, %eax
    jz      .Lcv_done
    movl    $1, %ecx
    movslq  %ecx, %rax
    movl    (%rbx,%rax,4), %esi
    movl    $2, %edx
.Lcv_pick:
    cmpl    g_rid(%rip), %edx
    jg      .Lcv_picked
    movslq  %edx, %rax
    movl    (%rbx,%rax,4), %eax
    cmpl    %esi, %eax
    jle     .Lcv_pick_next
    movl    %eax, %esi
    movl    %edx, %ecx
.Lcv_pick_next:
    incl    %edx
    jmp     .Lcv_pick
.Lcv_picked:
    addl    %esi, %r15d
    movl    %ecx, g_best(%rip)
    movslq  %ecx, %rax
    movl    (%r13,%rax,4), %edi
    movl    4(%r13,%rax,4), %esi
.Lcv_qloop:
    cmpl    %esi, %edi
    jge     .Lcv_spread
    movslq  %edi, %rax
    movl    (%r12,%rax,4), %ecx
    movslq  %ecx, %rcx
    movl    $-1, (%rbp,%rcx,4)
    incl    %edi
    jmp     .Lcv_qloop
.Lcv_spread:
    movl    $1, g_r(%rip)
.Lcv_sr:
    movl    g_r(%rip), %edx
    cmpl    g_rid(%rip), %edx
    jg      .Lcv_day
    cmpl    g_best(%rip), %edx
    je      .Lcv_sr_next
    movslq  %edx, %rdx
    movl    (%r13,%rdx,4), %edi
    movl    4(%r13,%rdx,4), %esi
.Lcv_sr_cell:
    cmpl    %esi, %edi
    jge     .Lcv_sr_next
    movslq  %edi, %rdx
    movl    (%r12,%rdx,4), %eax
    movl    %eax, %ecx
    shll    $4, %ecx
    SPREAD  0
    SPREAD  4
    SPREAD  8
    SPREAD  12
    incl    %edi
    jmp     .Lcv_sr_cell
.Lcv_sr_next:
    incl    g_r(%rip)
    jmp     .Lcv_sr
.Lcv_done:
    movl    %r15d, %eax
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbx
    popq    %rbp
    ret
    .size   containVirus, .-containVirus

    .bss
    .align  4
g_grid:
    .zero   10000
g_mark:
    .zero   10000
g_q:
    .zero   10000
g_nb:
    .zero   40000
g_nbtok:
    .zero   10000
g_nbrid:
    .zero   10000
g_nbcnt:
    .zero   10016
g_rs:
    .zero   10016
g_cells:
    .zero   10000
g_tok:
    .zero   4
g_scan:
    .zero   4
g_head:
    .zero   4
g_tail:
    .zero   4
g_ctop:
    .zero   4
g_rid:
    .zero   4
g_k:
    .zero   4
g_best:
    .zero   4
g_r:
    .zero   4

    .section .note.GNU-stack,"",@progbits
