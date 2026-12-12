# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3257. Maximum Value Sum by Placing Three Rooks II
    # long long maximumValueSum(int **board, int boardSize, int *boardColSize)
    # 选出 3 个互不同行、互不同列的格子使和最大。
    # 关键剪枝：最优解中每个格子一定是所在行的前 3 大，也一定是所在列的前 3 大。
    # 取“行前 3”与“列前 3”的交集，只保留其中值最大的 9 个候选，
    # 枚举候选三元组即可。
    #
    # System V AMD64 ABI: rdi = board, esi = boardSize, rdx = boardColSize
    .bss
    .balign 8
row_tc:
    .zero 1536 * 4
col_tr:
    .zero 1536 * 4
cand_val:
    .zero 16 * 8
cand_r:
    .zero 16 * 4
cand_c:
    .zero 16 * 4
cand_n:
    .zero 1 * 4
    .text
    .globl maximumValueSum
maximumValueSum:
    pushq %rbx
    pushq %rbp
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    subq $48, %rsp
    movq %rdi, %r12  # board
    movl %esi, %r13d  # m
    movl (%rdx), %r14d  # n
    # ---------- 每行前 3 大的列 ----------
    xorl %ebx, %ebx  # i
.LmaximumValueSump1_row:
    cmpl %r13d, %ebx
    jge .LmaximumValueSump1_done
    movq $9223372036854775808, %rax
    movq %rax, (%rsp)
    movq %rax, 8(%rsp)
    movq %rax, 16(%rsp)
    movl $-1, 24(%rsp)
    movl $-1, 28(%rsp)
    movl $-1, 32(%rsp)
    movq (%r12,%rbx,8), %rdx
    xorl %ebp, %ebp
.LmaximumValueSump1_col:
    cmpl %r14d, %ebp
    jge .LmaximumValueSump1_col_done
    movslq (%rdx,%rbp,4), %rax
    cmpq (%rsp), %rax
    jle .LmaximumValueSump1_try1
    movq 8(%rsp), %rcx
    movq %rcx, 16(%rsp)
    movl 28(%rsp), %ecx
    movl %ecx, 32(%rsp)
    movq (%rsp), %rcx
    movq %rcx, 8(%rsp)
    movl 24(%rsp), %ecx
    movl %ecx, 28(%rsp)
    movq %rax, (%rsp)
    movl %ebp, 24(%rsp)
    jmp .LmaximumValueSump1_next
.LmaximumValueSump1_try1:
    cmpq 8(%rsp), %rax
    jle .LmaximumValueSump1_try2
    movq 8(%rsp), %rcx
    movq %rcx, 16(%rsp)
    movl 28(%rsp), %ecx
    movl %ecx, 32(%rsp)
    movq %rax, 8(%rsp)
    movl %ebp, 28(%rsp)
    jmp .LmaximumValueSump1_next
.LmaximumValueSump1_try2:
    cmpq 16(%rsp), %rax
    jle .LmaximumValueSump1_next
    movq %rax, 16(%rsp)
    movl %ebp, 32(%rsp)
.LmaximumValueSump1_next:
    incl %ebp
    jmp .LmaximumValueSump1_col
.LmaximumValueSump1_col_done:
    leal (%rbx,%rbx,2), %edx
    leaq row_tc(%rip), %rdi
    movl 24(%rsp), %eax
    movl %eax, (%rdi,%rdx,4)
    movl 28(%rsp), %eax
    movl %eax, 4(%rdi,%rdx,4)
    movl 32(%rsp), %eax
    movl %eax, 8(%rdi,%rdx,4)
    incl %ebx
    jmp .LmaximumValueSump1_row
.LmaximumValueSump1_done:
    # ---------- 每列前 3 大的行 ----------
    xorl %ebp, %ebp  # j
.LmaximumValueSump2_col:
    cmpl %r14d, %ebp
    jge .LmaximumValueSump2_done
    movq $9223372036854775808, %rax
    movq %rax, (%rsp)
    movq %rax, 8(%rsp)
    movq %rax, 16(%rsp)
    movl $-1, 24(%rsp)
    movl $-1, 28(%rsp)
    movl $-1, 32(%rsp)
    xorl %ebx, %ebx  # i
.LmaximumValueSump2_row:
    cmpl %r13d, %ebx
    jge .LmaximumValueSump2_row_done
    movq (%r12,%rbx,8), %rdx
    movslq (%rdx,%rbp,4), %rax
    cmpq (%rsp), %rax
    jle .LmaximumValueSump2_try1
    movq 8(%rsp), %rcx
    movq %rcx, 16(%rsp)
    movl 28(%rsp), %ecx
    movl %ecx, 32(%rsp)
    movq (%rsp), %rcx
    movq %rcx, 8(%rsp)
    movl 24(%rsp), %ecx
    movl %ecx, 28(%rsp)
    movq %rax, (%rsp)
    movl %ebx, 24(%rsp)
    jmp .LmaximumValueSump2_next
.LmaximumValueSump2_try1:
    cmpq 8(%rsp), %rax
    jle .LmaximumValueSump2_try2
    movq 8(%rsp), %rcx
    movq %rcx, 16(%rsp)
    movl 28(%rsp), %ecx
    movl %ecx, 32(%rsp)
    movq %rax, 8(%rsp)
    movl %ebx, 28(%rsp)
    jmp .LmaximumValueSump2_next
.LmaximumValueSump2_try2:
    cmpq 16(%rsp), %rax
    jle .LmaximumValueSump2_next
    movq %rax, 16(%rsp)
    movl %ebx, 32(%rsp)
.LmaximumValueSump2_next:
    incl %ebx
    jmp .LmaximumValueSump2_row
.LmaximumValueSump2_row_done:
    leal (%rbp,%rbp,2), %edx
    leaq col_tr(%rip), %rdi
    movl 24(%rsp), %eax
    movl %eax, (%rdi,%rdx,4)
    movl 28(%rsp), %eax
    movl %eax, 4(%rdi,%rdx,4)
    movl 32(%rsp), %eax
    movl %eax, 8(%rdi,%rdx,4)
    incl %ebp
    jmp .LmaximumValueSump2_col
.LmaximumValueSump2_done:
    # ---------- 收集候选 ----------
    movl $0, cand_n(%rip)
    xorl %ebx, %ebx
.LmaximumValueSumcand_row:
    cmpl %r13d, %ebx
    jge .LmaximumValueSumcand_done
    xorl %ebp, %ebp
.LmaximumValueSumcand_k:
    leal (%rbx,%rbx,2), %edx
    leaq row_tc(%rip), %rdi
    leal (%rdx,%rbp,1), %ecx
    movl (%rdi,%rcx,4), %r10d  # 列 j
    leal (%r10,%r10,2), %ecx
    leaq col_tr(%rip), %rsi
    movl (%rsi,%rcx,4), %eax
    cmpl %ebx, %eax
    je .LmaximumValueSumcand_found
    movl 4(%rsi,%rcx,4), %eax
    cmpl %ebx, %eax
    je .LmaximumValueSumcand_found
    movl 8(%rsi,%rcx,4), %eax
    cmpl %ebx, %eax
    je .LmaximumValueSumcand_found
    jmp .LmaximumValueSumcand_next
.LmaximumValueSumcand_found:
    movq (%r12,%rbx,8), %rax
    movslq (%rax,%r10,4), %r8
    movl %ebx, %r9d
    call insert_cand
.LmaximumValueSumcand_next:
    incl %ebp
    cmpl $3, %ebp
    jl .LmaximumValueSumcand_k
    incl %ebx
    jmp .LmaximumValueSumcand_row
.LmaximumValueSumcand_done:
    movl cand_n(%rip), %r14d
    cmpl $3, %r14d
    jl .LmaximumValueSumfallback
    movq $9223372036854775808, %r15
    xorl %ebx, %ebx  # a
.LmaximumValueSumtri_a:
    cmpl %r14d, %ebx
    jge .LmaximumValueSumtri_done
    leal 1(%rbx), %ebp  # b
.LmaximumValueSumtri_b:
    cmpl %r14d, %ebp
    jge .LmaximumValueSumtri_next_a
    leal 1(%rbp), %r11d  # c
.LmaximumValueSumtri_c:
    cmpl %r14d, %r11d
    jge .LmaximumValueSumtri_next_b
    leaq cand_r(%rip), %rdi
    movl (%rdi,%rbx,4), %eax
    movl (%rdi,%rbp,4), %r8d
    movl (%rdi,%r11,4), %r9d
    cmpl %r8d, %eax
    je .LmaximumValueSumtri_skip
    cmpl %r9d, %eax
    je .LmaximumValueSumtri_skip
    cmpl %r9d, %r8d
    je .LmaximumValueSumtri_skip
    leaq cand_c(%rip), %rdi
    movl (%rdi,%rbx,4), %eax
    movl (%rdi,%rbp,4), %r8d
    movl (%rdi,%r11,4), %r9d
    cmpl %r8d, %eax
    je .LmaximumValueSumtri_skip
    cmpl %r9d, %eax
    je .LmaximumValueSumtri_skip
    cmpl %r9d, %r8d
    je .LmaximumValueSumtri_skip
    leaq cand_val(%rip), %rdi
    movq (%rdi,%rbx,8), %rax
    addq (%rdi,%rbp,8), %rax
    addq (%rdi,%r11,8), %rax
    cmpq %r15, %rax
    jle .LmaximumValueSumtri_skip
    movq %rax, %r15
.LmaximumValueSumtri_skip:
    incl %r11d
    jmp .LmaximumValueSumtri_c
.LmaximumValueSumtri_next_b:
    incl %ebp
    jmp .LmaximumValueSumtri_b
.LmaximumValueSumtri_next_a:
    incl %ebx
    jmp .LmaximumValueSumtri_a
.LmaximumValueSumtri_done:
    movq %r15, %rax
    jmp .LmaximumValueSumret
.LmaximumValueSumfallback:
    xorl %eax, %eax
.LmaximumValueSumret:
    addq $48, %rsp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbp
    popq %rbx
    ret
    # 把 (r8=value, r9d=row, r10d=col) 插入按值降序的前 9 候选
insert_cand:
    movl cand_n(%rip), %ecx
    cmpl $9, %ecx
    jl .Linsert_candic_room
    leaq cand_val(%rip), %rdi
    cmpq 64(%rdi), %r8
    jle .Linsert_candic_ret
    movl $8, %edx
    jmp .Linsert_candic_shift
.Linsert_candic_room:
    movl %ecx, %edx
    incl %ecx
    movl %ecx, cand_n(%rip)
.Linsert_candic_shift:
    leaq cand_val(%rip), %rdi
    leaq cand_r(%rip), %rsi
    leaq cand_c(%rip), %r11
.Linsert_candic_loop:
    testl %edx, %edx
    jz .Linsert_candic_place
    movq -8(%rdi,%rdx,8), %rax
    cmpq %r8, %rax
    jge .Linsert_candic_place
    movq %rax, (%rdi,%rdx,8)
    movl -4(%rsi,%rdx,4), %eax
    movl %eax, (%rsi,%rdx,4)
    movl -4(%r11,%rdx,4), %eax
    movl %eax, (%r11,%rdx,4)
    decl %edx
    jmp .Linsert_candic_loop
.Linsert_candic_place:
    movq %r8, (%rdi,%rdx,8)
    movl %r9d, (%rsi,%rdx,4)
    movl %r10d, (%r11,%rdx,4)
.Linsert_candic_ret:
    ret
    .section .note.GNU-stack,"",@progbits

