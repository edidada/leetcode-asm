# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3418. Maximum Amount of Money Robot Can Earn
    # int maximumAmount(int **coins, int coinsSize, int *coinsColSize)
    # 网格 DP，每格维护使用 0/1/2 次“消除负数”机会时的最大收益：
    #   dp[c][t] = max(上方, 左方) + coins[r][c]
    # 若当前格为负数且 t > 0，还可以用一次机会，把该格变成 0：
    #   dp[c][t] = max(dp[c][t], max(上方, 左方)[t-1])
    # 按列滚动更新，每格用 3 个值的临时数组计算。
    #
    # System V AMD64 ABI: rdi = coins, esi = coinsSize, rdx = coinsColSize
    .bss
    .balign 4
mm_dp:
    .zero 30015 * 4
    .text
    .globl maximumAmount
maximumAmount:
    pushq %rbx
    pushq %rbp
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    subq $16, %rsp
    movl %esi, %r12d  # rows
    movl (%rdx), %r13d  # cols
    leaq mm_dp(%rip), %r14
    movl %r13d, %ecx
    imull $3, %ecx
    xorl %eax, %eax
.LmaximumAmountclr:
    testl %ecx, %ecx
    jle .LmaximumAmountclr_done
    decl %ecx
    movl %eax, (%r14,%rcx,4)
    jmp .LmaximumAmountclr
.LmaximumAmountclr_done:
    # 起点 (0, 0)
    movq (%rdi), %r8
    movl (%r8), %eax
    movl %eax, (%r14)
    movl %eax, %ecx
    testl %ecx, %ecx
    jns .LmaximumAmountv_pos
    xorl %ecx, %ecx
.LmaximumAmountv_pos:
    movl %ecx, 4(%r14)
    movl %ecx, 8(%r14)
    xorl %ebx, %ebx  # r
.LmaximumAmountrow_loop:
    cmpl %r12d, %ebx
    jge .LmaximumAmountdone
    movq (%rdi,%rbx,8), %r15
    xorl %ebp, %ebp
    testl %ebx, %ebx
    jnz .LmaximumAmountcol_loop
    movl $1, %ebp
.LmaximumAmountcol_loop:
    cmpl %r13d, %ebp
    jge .LmaximumAmountnext_row
    movl (%r15,%rbp,4), %r8d  # v
    xorl %ecx, %ecx  # t
.LmaximumAmountt_loop:
    movl $-1000000000, %r9d
    testl %ebx, %ebx
    jz .LmaximumAmountno_up
    leaq (%rbp,%rbp,2), %r10
    shlq $2, %r10
    leaq (%r10,%rcx,4), %r10
    movl (%r14,%r10,1), %r11d
    cmpl %r9d, %r11d
    jle .LmaximumAmountno_up
    movl %r11d, %r9d
.LmaximumAmountno_up:
    testl %ebp, %ebp
    jz .LmaximumAmountno_left
    leaq (%rbp,%rbp,2), %r10
    leaq -3(%r10), %r10
    shlq $2, %r10
    leaq (%r10,%rcx,4), %r10
    movl (%r14,%r10,1), %r11d
    cmpl %r9d, %r11d
    jle .LmaximumAmountno_left
    movl %r11d, %r9d
.LmaximumAmountno_left:
    addl %r8d, %r9d
    movl %r9d, (%rsp,%rcx,4)
    testl %r8d, %r8d
    jns .LmaximumAmountt_next
    testl %ecx, %ecx
    jz .LmaximumAmountt_next
    movl $-1000000000, %r9d
    testl %ebx, %ebx
    jz .LmaximumAmountn_no_up
    leaq (%rbp,%rbp,2), %r10
    shlq $2, %r10
    leaq -1(%rcx), %r11
    leaq (%r10,%r11,4), %r10
    movl (%r14,%r10,1), %r11d
    cmpl %r9d, %r11d
    jle .LmaximumAmountn_no_up
    movl %r11d, %r9d
.LmaximumAmountn_no_up:
    testl %ebp, %ebp
    jz .LmaximumAmountn_no_left
    leaq (%rbp,%rbp,2), %r10
    leaq -3(%r10), %r10
    shlq $2, %r10
    leaq -1(%rcx), %r11
    leaq (%r10,%r11,4), %r10
    movl (%r14,%r10,1), %r11d
    cmpl %r9d, %r11d
    jle .LmaximumAmountn_no_left
    movl %r11d, %r9d
.LmaximumAmountn_no_left:
    movl (%rsp,%rcx,4), %r11d
    cmpl %r11d, %r9d
    jle .LmaximumAmountt_next
    movl %r9d, (%rsp,%rcx,4)
.LmaximumAmountt_next:
    incl %ecx
    cmpl $3, %ecx
    jl .LmaximumAmountt_loop
    # 写回 dp[c]
    leaq (%rbp,%rbp,2), %r10
    shlq $2, %r10
    movq (%rsp), %rax
    movq %rax, (%r14,%r10,1)
    movl 8(%rsp), %eax
    movl %eax, 8(%r14,%r10,1)
    incl %ebp
    jmp .LmaximumAmountcol_loop
.LmaximumAmountnext_row:
    incl %ebx
    jmp .LmaximumAmountrow_loop
.LmaximumAmountdone:
    leaq (%r13,%r13,2), %r10
    leaq -3(%r10), %r10
    shlq $2, %r10
    movl (%r14,%r10,1), %eax
    movl 4(%r14,%r10,1), %ecx
    cmpl %eax, %ecx
    jle .LmaximumAmounta1
    movl %ecx, %eax
.LmaximumAmounta1:
    movl 8(%r14,%r10,1), %ecx
    cmpl %eax, %ecx
    jle .LmaximumAmountout
    movl %ecx, %eax
.LmaximumAmountout:
    addq $16, %rsp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbp
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

