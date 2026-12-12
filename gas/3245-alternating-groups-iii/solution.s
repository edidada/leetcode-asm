# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3245. Alternating Groups III
    # int *numberOfAlternatingGroups(int *colors, int colorsSize, int **queries,
    #                                int queriesSize, int *queriesColSize,
    #                                int *returnSize)
    # colors 只有 0/1，定义 e[i] = colors[i] ^ colors[(i+1) % n]，表示相邻不同。
    # 一个长度为 k 的交替组对应 e 上长度为 k-1 的连续全 1 窗口（环形）。
    #
    # 用两棵 Fenwick 树维护所有极大 1 段的“长度分布”：
    #   - cnt[len]：长度为 len 的段个数；
    #   - sum[len]：长度之和。
    # 查询长度 L 时，长度 >= L 的段贡献为 sum - (L-1)*cnt。
    # 环形的首尾两段需要单独合并处理。更新颜色只会改变两条 e 边，
    # 用另一棵 Fenwick 树维护 0 的位置，从而找到相邻的段边界并局部更新。
    #
    # System V AMD64 ABI: rdi = colors, esi = colorsSize, rdx = queries,
    #                     ecx = queriesSize, r8 = queriesColSize, r9 = returnSize
    .bss
    .balign 4
col_buf:
    .zero 50010 * 4
diff_e:
    .zero 50010 * 4
zero_bit:
    .zero 50010 * 4
cnt_bit:
    .zero 50010 * 4
len_bit:
    .zero 50010 * 4
out_arr:
    .zero 50010 * 4
bit_n:
    .zero 1 * 4
tot_cnt:
    .zero 1 * 4
tot_len:
    .zero 1 * 4
ztot:
    .zero 1 * 4
    .text
    .globl numberOfAlternatingGroups
numberOfAlternatingGroups:
    pushq %rbx
    pushq %rbp
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    subq $32, %rsp
    movq %r9, (%rsp)  # returnSize
    movq %rdi, %r12  # colors
    movl %esi, %r13d  # n
    movq %rdx, %r14  # queries
    movl %ecx, %r15d  # queriesSize
    movl %r13d, bit_n(%rip)
    # 复制颜色，避免修改输入
    leaq col_buf(%rip), %rdi
    xorl %ecx, %ecx
.LnumberOfAlternatingGroupscopy:
    cmpl %r13d, %ecx
    jge .LnumberOfAlternatingGroupscopied
    movl (%r12,%rcx,4), %eax
    movl %eax, (%rdi,%rcx,4)
    incl %ecx
    jmp .LnumberOfAlternatingGroupscopy
.LnumberOfAlternatingGroupscopied:
    # e[i] = colors[i] ^ colors[(i+1) % n]
    xorl %ecx, %ecx
.LnumberOfAlternatingGroupsdiff:
    cmpl %r13d, %ecx
    jge .LnumberOfAlternatingGroupsdiff_done
    movl %ecx, %eax
    incl %eax
    cmpl %r13d, %eax
    jne .LnumberOfAlternatingGroupsdiff_idx
    xorl %eax, %eax
.LnumberOfAlternatingGroupsdiff_idx:
    leaq col_buf(%rip), %rdi
    movl (%rdi,%rcx,4), %edx
    xorl (%rdi,%rax,4), %edx
    leaq diff_e(%rip), %rdi
    movl %edx, (%rdi,%rcx,4)
    incl %ecx
    jmp .LnumberOfAlternatingGroupsdiff
.LnumberOfAlternatingGroupsdiff_done:
    # 清空三棵 Fenwick 树
    leaq zero_bit(%rip), %rdi
    xorl %eax, %eax
    movl %r13d, %ecx
    addl $2, %ecx
    rep stosl
    leaq cnt_bit(%rip), %rdi
    xorl %eax, %eax
    movl %r13d, %ecx
    addl $2, %ecx
    rep stosl
    leaq len_bit(%rip), %rdi
    xorl %eax, %eax
    movl %r13d, %ecx
    addl $2, %ecx
    rep stosl
    movl $0, tot_cnt(%rip)
    movl $0, tot_len(%rip)
    movl $0, ztot(%rip)
    # 建立初始的 0 位置与 1 段
    xorl %r12d, %r12d  # i
.LnumberOfAlternatingGroupsbuild:
    cmpl %r13d, %r12d
    jge .LnumberOfAlternatingGroupsbuild_done
    leaq diff_e(%rip), %rax
    cmpl $0, (%rax,%r12,4)
    jne .LnumberOfAlternatingGroupsbuild_run
    leaq zero_bit(%rip), %rdi
    movl %r12d, %esi
    incl %esi
    movl $1, %edx
    movl %r13d, %ecx
    call bit_add
    incl ztot(%rip)
    incl %r12d
    jmp .LnumberOfAlternatingGroupsbuild
.LnumberOfAlternatingGroupsbuild_run:
    movl %r12d, %r8d  # start
.LnumberOfAlternatingGroupsbr_scan:
    incl %r12d
    cmpl %r13d, %r12d
    jge .LnumberOfAlternatingGroupsbr_done
    leaq diff_e(%rip), %rax
    cmpl $0, (%rax,%r12,4)
    jne .LnumberOfAlternatingGroupsbr_scan
.LnumberOfAlternatingGroupsbr_done:
    movl %r12d, %esi
    subl %r8d, %esi
    movl $1, %edx
    call run_add
    jmp .LnumberOfAlternatingGroupsbuild
.LnumberOfAlternatingGroupsbuild_done:
    xorl %ebx, %ebx  # query index
    xorl %ebp, %ebp  # result count
.LnumberOfAlternatingGroupsqloop:
    cmpl %r15d, %ebx
    jge .LnumberOfAlternatingGroupsqdone
    movq (%r14,%rbx,8), %rax
    movl (%rax), %ecx  # query type
    cmpl $1, %ecx
    je .LnumberOfAlternatingGroupsqcount
    # type 2: 更新 colors[index] = color
    movl 4(%rax), %r12d  # index
    movl 8(%rax), %r9d  # color
    leaq col_buf(%rip), %r10
    cmpl %r9d, (%r10,%r12,4)
    je .LnumberOfAlternatingGroupsqnext
    movl %r9d, (%r10,%r12,4)
    # 边 index 的新值
    movl %r12d, %eax
    incl %eax
    cmpl %r13d, %eax
    jne .LnumberOfAlternatingGroupsn1
    xorl %eax, %eax
.LnumberOfAlternatingGroupsn1:
    movl (%r10,%r12,4), %edx
    xorl (%r10,%rax,4), %edx
    movl %edx, 8(%rsp)
    # 边 index-1 的新值
    movl %r12d, %ecx
    decl %ecx
    jns .LnumberOfAlternatingGroupsn2
    movl %r13d, %ecx
    decl %ecx
.LnumberOfAlternatingGroupsn2:
    movl %ecx, %eax
    incl %eax
    cmpl %r13d, %eax
    jne .LnumberOfAlternatingGroupsn3
    xorl %eax, %eax
.LnumberOfAlternatingGroupsn3:
    movl (%r10,%rcx,4), %edx
    xorl (%r10,%rax,4), %edx
    movl %edx, 12(%rsp)
    movl %r12d, %edi
    movl 8(%rsp), %esi
    call toggle
    movl %r12d, %edi
    decl %edi
    jns .LnumberOfAlternatingGroupsp2
    movl %r13d, %edi
    decl %edi
.LnumberOfAlternatingGroupsp2:
    movl 12(%rsp), %esi
    call toggle
    jmp .LnumberOfAlternatingGroupsqnext
.LnumberOfAlternatingGroupsqcount:
    movl 4(%rax), %r12d  # size
    cmpl $1, %r12d
    jne .LnumberOfAlternatingGroupsqc_not1
    movl %r13d, %eax
    jmp .LnumberOfAlternatingGroupsqc_store
.LnumberOfAlternatingGroupsqc_not1:
    cmpl %r13d, %r12d
    jle .LnumberOfAlternatingGroupsqc_le
    xorl %eax, %eax
    jmp .LnumberOfAlternatingGroupsqc_store
.LnumberOfAlternatingGroupsqc_le:
    movl %r12d, %ecx
    decl %ecx  # L = size - 1
    movl %ecx, 16(%rsp)
    movl ztot(%rip), %eax
    testl %eax, %eax
    jnz .LnumberOfAlternatingGroupsqc_zero
    movl %r13d, %eax  # 全部相邻不同
    jmp .LnumberOfAlternatingGroupsqc_store
.LnumberOfAlternatingGroupsqc_zero:
    xorl %r9d, %r9d  # pref count
    xorl %r10d, %r10d  # pref length
    movl %ecx, %esi
    decl %esi  # L - 1
    testl %esi, %esi
    jle .LnumberOfAlternatingGroupsqc_pref_done
    leaq cnt_bit(%rip), %rdi
    call bit_sum
    movl %eax, %r9d
    movl 16(%rsp), %esi
    decl %esi
    leaq len_bit(%rip), %rdi
    call bit_sum
    movl %eax, %r10d
.LnumberOfAlternatingGroupsqc_pref_done:
    movl tot_cnt(%rip), %eax
    subl %r9d, %eax
    movslq %eax, %rax
    movl tot_len(%rip), %edx
    subl %r10d, %edx
    movslq %edx, %rdx
    movl 16(%rsp), %ecx
    decl %ecx
    movslq %ecx, %rcx
    imulq %rcx, %rax
    subq %rax, %rdx
    movq %rdx, 24(%rsp)  # T
    leaq zero_bit(%rip), %rdi
    movl $1, %esi
    movl bit_n(%rip), %ecx
    call bit_kth
    decl %eax
    movl %eax, 20(%rsp)  # first zero
    movl ztot(%rip), %esi
    leaq zero_bit(%rip), %rdi
    movl bit_n(%rip), %ecx
    call bit_kth
    decl %eax
    movl %r13d, %r9d
    decl %r9d
    subl %eax, %r9d  # B = n-1-last
    movl 20(%rsp), %r8d  # A = first
    movq 24(%rsp), %r11  # T
    movl 16(%rsp), %eax  # L
    xorl %edx, %edx
    cmpl %eax, %r8d
    jl .LnumberOfAlternatingGroupsca_done
    movl %r8d, %edx
    subl %eax, %edx
    incl %edx
.LnumberOfAlternatingGroupsca_done:
    movslq %edx, %rdx
    subq %rdx, %r11
    xorl %edx, %edx
    cmpl %eax, %r9d
    jl .LnumberOfAlternatingGroupscb_done
    movl %r9d, %edx
    subl %eax, %edx
    incl %edx
.LnumberOfAlternatingGroupscb_done:
    movslq %edx, %rdx
    subq %rdx, %r11
    movl %r8d, %edx
    addl %r9d, %edx
    xorl %ecx, %ecx
    cmpl %eax, %edx
    jl .LnumberOfAlternatingGroupscm_done
    subl %eax, %edx
    incl %edx
    movl %edx, %ecx
.LnumberOfAlternatingGroupscm_done:
    movslq %ecx, %rcx
    addq %rcx, %r11
    movl %r11d, %eax
.LnumberOfAlternatingGroupsqc_store:
    leaq out_arr(%rip), %rdi
    movl %eax, (%rdi,%rbp,4)
    incl %ebp
.LnumberOfAlternatingGroupsqnext:
    incl %ebx
    jmp .LnumberOfAlternatingGroupsqloop
.LnumberOfAlternatingGroupsqdone:
    movq (%rsp), %rdi
    movl %ebp, (%rdi)
    leaq out_arr(%rip), %rax
    addq $32, %rsp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbp
    popq %rbx
    ret
    # ---------------------------------------------------------------
    # toggle(p, newbit)：把 e[p] 改成 newbit，并维护三个结构
    # edi = p, esi = newbit
    # ---------------------------------------------------------------
toggle:
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    movl %edi, %r12d
    movl %esi, %r13d
    leaq diff_e(%rip), %rax
    cmpl %r13d, (%rax,%r12,4)
    je .Ltoggletg_ret
    leaq zero_bit(%rip), %rdi
    movl %r12d, %esi
    call bit_sum
    movl %eax, %ebx  # zc = p 之前的 0 个数
    testl %r13d, %r13d
    jnz .Ltoggletg_to_one
    # ---- 1 -> 0 ----
    movl $-1, %r14d  # prev zero
    testl %ebx, %ebx
    jz .Ltoggletg_prev1
    leaq zero_bit(%rip), %rdi
    movl %ebx, %esi
    movl bit_n(%rip), %ecx
    call bit_kth
    leal -1(%rax), %r14d
.Ltoggletg_prev1:
    movl bit_n(%rip), %r15d  # next zero 默认 n
    movl ztot(%rip), %eax
    cmpl %eax, %ebx
    jge .Ltoggletg_next1
    leaq zero_bit(%rip), %rdi
    movl %ebx, %esi
    incl %esi
    movl bit_n(%rip), %ecx
    call bit_kth
    leal -1(%rax), %r15d
.Ltoggletg_next1:
    movl %r15d, %esi
    subl %r14d, %esi
    decl %esi  # 原段长度
    movl $-1, %edx
    call run_add
    movl %r12d, %esi
    subl %r14d, %esi
    decl %esi  # 左半段
    testl %esi, %esi
    jle .Ltoggletg_b1
    movl $1, %edx
    call run_add
.Ltoggletg_b1:
    movl %r15d, %esi
    subl %r12d, %esi
    decl %esi  # 右半段
    testl %esi, %esi
    jle .Ltoggletg_set0
    movl $1, %edx
    call run_add
.Ltoggletg_set0:
    leaq diff_e(%rip), %rax
    movl $0, (%rax,%r12,4)
    leaq zero_bit(%rip), %rdi
    movl %r12d, %esi
    incl %esi
    movl $1, %edx
    movl bit_n(%rip), %ecx
    call bit_add
    incl ztot(%rip)
    jmp .Ltoggletg_ret
    # ---- 0 -> 1 ----
.Ltoggletg_to_one:
    movl $-1, %r14d
    testl %ebx, %ebx
    jz .Ltoggletg_prev2
    leaq zero_bit(%rip), %rdi
    movl %ebx, %esi
    movl bit_n(%rip), %ecx
    call bit_kth
    leal -1(%rax), %r14d
.Ltoggletg_prev2:
    movl bit_n(%rip), %r15d
    movl ztot(%rip), %eax
    movl %ebx, %ecx
    incl %ecx
    cmpl %eax, %ecx
    jge .Ltoggletg_next2
    leaq zero_bit(%rip), %rdi
    movl %ebx, %esi
    addl $2, %esi
    movl bit_n(%rip), %ecx
    call bit_kth
    leal -1(%rax), %r15d
.Ltoggletg_next2:
    movl %r12d, %esi
    subl %r14d, %esi
    decl %esi
    testl %esi, %esi
    jle .Ltoggletg_b2
    movl $-1, %edx
    call run_add
.Ltoggletg_b2:
    movl %r15d, %esi
    subl %r12d, %esi
    decl %esi
    testl %esi, %esi
    jle .Ltoggletg_merge
    movl $-1, %edx
    call run_add
.Ltoggletg_merge:
    movl %r15d, %esi
    subl %r14d, %esi
    decl %esi
    movl $1, %edx
    call run_add
    leaq diff_e(%rip), %rax
    movl $1, (%rax,%r12,4)
    leaq zero_bit(%rip), %rdi
    movl %r12d, %esi
    incl %esi
    movl $-1, %edx
    movl bit_n(%rip), %ecx
    call bit_add
    decl ztot(%rip)
.Ltoggletg_ret:
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    ret
    # ---------------------------------------------------------------
    # run_add(R, delta)：把长度 R 的段计数/总长度加上 delta
    # esi = R, edx = delta
    # ---------------------------------------------------------------
run_add:
    testl %esi, %esi
    jle .Lrun_addra_ret
    pushq %rbx
    movl %edx, %ebx
    leaq cnt_bit(%rip), %rdi
    movl bit_n(%rip), %ecx
    movl %esi, %eax
.Lrun_addra_cnt:
    cmpl %ecx, %eax
    jg .Lrun_addra_cnt_done
    addl %ebx, (%rdi,%rax,4)
    movl %eax, %r8d
    negl %r8d
    andl %eax, %r8d
    addl %r8d, %eax
    jmp .Lrun_addra_cnt
.Lrun_addra_cnt_done:
    movl %ebx, %r9d
    imull %esi, %r9d
    leaq len_bit(%rip), %rdi
    movl %esi, %eax
.Lrun_addra_len:
    cmpl %ecx, %eax
    jg .Lrun_addra_len_done
    addl %r9d, (%rdi,%rax,4)
    movl %eax, %r8d
    negl %r8d
    andl %eax, %r8d
    addl %r8d, %eax
    jmp .Lrun_addra_len
.Lrun_addra_len_done:
    addl %ebx, tot_cnt(%rip)
    addl %r9d, tot_len(%rip)
    popq %rbx
.Lrun_addra_ret:
    ret
    # ---------------------------------------------------------------
    # Fenwick 基本操作
    # ---------------------------------------------------------------
    # bit_add(base=rdi, index=esi, delta=edx, limit=ecx)
bit_add:
    movl %esi, %eax
.Lbit_addba_loop:
    cmpl %ecx, %eax
    jg .Lbit_addba_ret
    addl %edx, (%rdi,%rax,4)
    movl %eax, %r8d
    negl %r8d
    andl %eax, %r8d
    addl %r8d, %eax
    jmp .Lbit_addba_loop
.Lbit_addba_ret:
    ret
    # bit_sum(base=rdi, index=esi) -> eax
bit_sum:
    xorl %eax, %eax
.Lbit_sumbs_loop:
    testl %esi, %esi
    jle .Lbit_sumbs_ret
    addl (%rdi,%rsi,4), %eax
    movl %esi, %ecx
    negl %ecx
    andl %esi, %ecx
    subl %ecx, %esi
    jmp .Lbit_sumbs_loop
.Lbit_sumbs_ret:
    ret
    # bit_kth(base=rdi, k=esi, limit=ecx) -> eax (1-based)
bit_kth:
    movl %ecx, %r10d
    bsrl %r10d, %r9d
    movl %r9d, %ecx
    movl $1, %r9d
    shll %cl, %r9d
    xorl %eax, %eax
.Lbit_kthbk_loop:
    testl %r9d, %r9d
    jz .Lbit_kthbk_done
    leal (%rax,%r9,1), %r11d
    cmpl %r10d, %r11d
    jg .Lbit_kthbk_skip
    movl (%rdi,%r11,4), %ecx
    cmpl %esi, %ecx
    jae .Lbit_kthbk_skip
    subl %ecx, %esi
    movl %r11d, %eax
.Lbit_kthbk_skip:
    shrl $1, %r9d
    jmp .Lbit_kthbk_loop
.Lbit_kthbk_done:
    incl %eax
    ret
    .section .note.GNU-stack,"",@progbits

