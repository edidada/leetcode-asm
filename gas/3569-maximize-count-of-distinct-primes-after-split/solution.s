# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3569. Maximize Count of Distinct Primes After Split
    # int *maximumCount(int *nums, int numsSize, int **queries, int queriesSize,
    #                   int *queriesColSize, int *returnSize)
    #
    # 对每个质数 p，记录它出现的最左位置 first 和最右位置 last。
    # 在切分点 k 处，p 对答案的贡献为：
    #   1（总在某一侧出现）+ 1（若 first < k <= last，两侧各出现一次）。
    # 因此答案 = 当前不同质数个数 + 所有区间 [first+1, last] 在 k 上的最大重叠数。
    # 用带懒标记的线段树维护区间加与全局最大值；用分块计数快速找到删除后的
    # 新 first / last。查询逐个在线处理，结果写入静态数组。
    #
    # System V AMD64 ABI: rdi = nums, esi = numsSize, rdx = queries,
    #                     ecx = queriesSize, r8 = queriesColSize, r9 = returnSize
    .equ TP_MAXP, 9600
    .equ TP_NB, 256
    .bss
    .balign 4
tp_sieve:
    .zero 100001 * 1
tp_id:
    .zero 100001 * 4
tp_counts:
    .zero 2457600 * 2
tp_total:
    .zero 9600 * 4
tp_first:
    .zero 9600 * 4
tp_last:
    .zero 9600 * 4
tp_smax:
    .zero 200020 * 4
tp_slazy:
    .zero 200020 * 4
tp_out:
    .zero 50005 * 4
tp_numsptr:
    .zero 1 * 8
tp_qptr:
    .zero 1 * 8
tp_retsize:
    .zero 1 * 8
tp_n:
    .zero 1 * 4
tp_nb:
    .zero 1 * 4
tp_idcount:
    .zero 1 * 4
tp_distinct:
    .zero 1 * 4
tp_qsize:
    .zero 1 * 4
    .text
    # 在区间 [ql, qr] 上加 v，线段树维护全局最大值。
    # edi = node, esi = nl, edx = nr, ecx = ql, r8d = qr, r9d = v
tp_seg_add:
    pushq %rbp
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    subq $8, %rsp
    movl %edi, %ebx
    movl %esi, %r12d
    movl %edx, %r13d
    movl %ecx, %r14d
    movl %r8d, %r15d
    movl %r9d, %ebp
    cmpl %r12d, %r14d
    jg .Ltp_seg_addsplit
    cmpl %r15d, %r13d
    jle .Ltp_seg_addfull
.Ltp_seg_addsplit:
    movl %r12d, %eax
    addl %r13d, %eax
    sarl $1, %eax
    movl %eax, (%rsp)
    cmpl %eax, %r14d
    jg .Ltp_seg_addno_left
    movl %ebx, %edi
    addl %edi, %edi
    movl %r12d, %esi
    movl (%rsp), %edx
    movl %r14d, %ecx
    movl %r15d, %r8d
    movl %ebp, %r9d
    call tp_seg_add
.Ltp_seg_addno_left:
    movl (%rsp), %eax
    cmpl %eax, %r15d
    jle .Ltp_seg_addno_right
    movl %ebx, %edi
    addl %edi, %edi
    incl %edi
    movl (%rsp), %esi
    incl %esi
    movl %r13d, %edx
    movl %r14d, %ecx
    movl %r15d, %r8d
    movl %ebp, %r9d
    call tp_seg_add
.Ltp_seg_addno_right:
    leaq tp_smax(%rip), %r10
    leaq tp_slazy(%rip), %r11
    movl (%r11,%rbx,4), %ecx
    movl (%r10,%rbx,8), %edx
    movl 4(%r10,%rbx,8), %esi
    cmpl %esi, %edx
    jge .Ltp_seg_addkeep
    movl %esi, %edx
.Ltp_seg_addkeep:
    addl %ecx, %edx
    movl %edx, (%r10,%rbx,4)
    jmp .Ltp_seg_addret
.Ltp_seg_addfull:
    leaq tp_smax(%rip), %r10
    leaq tp_slazy(%rip), %r11
    addl %r9d, (%r10,%rdi,4)
    addl %r9d, (%r11,%rdi,4)
.Ltp_seg_addret:
    addq $8, %rsp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    popq %rbp
    ret
    # 返回 edi 号质数当前最左出现位置；不存在返回 -1。
tp_find_first:
    movq tp_numsptr(%rip), %r8
    movl tp_n(%rip), %r9d
    leaq tp_id(%rip), %r10
    leaq tp_counts(%rip), %r11
    xorl %ecx, %ecx
.Ltp_find_firstloop_b:
    cmpl tp_nb(%rip), %ecx
    jge .Ltp_find_firstnone
    movl %edi, %eax
    shll $8, %eax
    addl %ecx, %eax
    movzwl (%r11,%rax,2), %edx
    testl %edx, %edx
    jz .Ltp_find_firstnext_b
    movl %ecx, %eax
    shll $8, %eax
    movl %eax, %edx
    addl $256, %edx
    cmpl %r9d, %edx
    jle .Ltp_find_firstscan
    movl %r9d, %edx
.Ltp_find_firstscan:
    cmpl %edx, %eax
    jge .Ltp_find_firstnext_b
    movl (%r8,%rax,4), %esi
    movl (%r10,%rsi,4), %esi
    cmpl %edi, %esi
    je .Ltp_find_firstfound
    incl %eax
    jmp .Ltp_find_firstscan
.Ltp_find_firstnext_b:
    incl %ecx
    jmp .Ltp_find_firstloop_b
.Ltp_find_firstfound:
    ret
.Ltp_find_firstnone:
    movl $-1, %eax
    ret
    # 返回 edi 号质数当前最右出现位置；不存在返回 -1。
tp_find_last:
    movq tp_numsptr(%rip), %r8
    movl tp_n(%rip), %r9d
    leaq tp_id(%rip), %r10
    leaq tp_counts(%rip), %r11
    movl tp_nb(%rip), %ecx
    decl %ecx
.Ltp_find_lastloop_b:
    testl %ecx, %ecx
    js .Ltp_find_lastnone
    movl %edi, %eax
    shll $8, %eax
    addl %ecx, %eax
    movzwl (%r11,%rax,2), %edx
    testl %edx, %edx
    jz .Ltp_find_lastprev_b
    movl %ecx, %eax
    shll $8, %eax
    movl %eax, %edx
    addl $256, %edx
    cmpl %r9d, %edx
    jle .Ltp_find_lastscan
    movl %r9d, %edx
.Ltp_find_lastscan:
    decl %edx
    cmpl %eax, %edx
    jl .Ltp_find_lastprev_b
    movl (%r8,%rdx,4), %esi
    movl (%r10,%rsi,4), %esi
    cmpl %edi, %esi
    je .Ltp_find_lastfound
    jmp .Ltp_find_lastscan
.Ltp_find_lastprev_b:
    decl %ecx
    jmp .Ltp_find_lastloop_b
.Ltp_find_lastfound:
    movl %edx, %eax
    ret
.Ltp_find_lastnone:
    movl $-1, %eax
    ret
    .globl maximumCount
maximumCount:
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    subq $16, %rsp
    movq %rdi, %r12  # nums
    movl %esi, %r13d  # n
    movq %rdx, %r14  # queries
    movl %ecx, %r15d  # queriesSize
    movq %r9, tp_retsize(%rip)
    movq %r12, tp_numsptr(%rip)
    movl %r13d, tp_n(%rip)
    movq %r14, tp_qptr(%rip)
    movl %r15d, tp_qsize(%rip)
    # 筛法求 1e5 以内的质数，并给每个质数一个紧凑编号
    leaq tp_sieve(%rip), %r8
    xorl %ecx, %ecx
.LmaximumCountset_one:
    movb $1, (%r8,%rcx,1)
    incl %ecx
    cmpl $100001, %ecx
    jl .LmaximumCountset_one
    movb $0, (%r8)
    movb $0, 1(%r8)
    movl $2, %ecx
.LmaximumCountsieve_outer:
    cmpl $317, %ecx
    jge .LmaximumCountassign
    cmpb $0, (%r8,%rcx,1)
    je .LmaximumCountsieve_next
    movl %ecx, %eax
    imull %ecx, %eax
.LmaximumCountmark:
    cmpl $100000, %eax
    jg .LmaximumCountsieve_next
    movb $0, (%r8,%rax,1)
    addl %ecx, %eax
    jmp .LmaximumCountmark
.LmaximumCountsieve_next:
    incl %ecx
    jmp .LmaximumCountsieve_outer
.LmaximumCountassign:
    leaq tp_id(%rip), %r9
    xorl %r10d, %r10d
    xorl %ecx, %ecx
.LmaximumCountassign_loop:
    cmpl $100001, %ecx
    jge .LmaximumCountassign_done
    cmpb $0, (%r8,%rcx,1)
    je .LmaximumCountnot_prime
    movl %r10d, (%r9,%rcx,4)
    incl %r10d
    jmp .LmaximumCountassign_next
.LmaximumCountnot_prime:
    movl $-1, (%r9,%rcx,4)
.LmaximumCountassign_next:
    incl %ecx
    jmp .LmaximumCountassign_loop
.LmaximumCountassign_done:
    movl %r10d, tp_idcount(%rip)
    movl %r13d, %eax
    addl $255, %eax
    shrl $8, %eax
    movl %eax, tp_nb(%rip)
    # 清空每个质数的统计
    leaq tp_total(%rip), %r8
    leaq tp_first(%rip), %r9
    leaq tp_last(%rip), %r10
    leaq tp_counts(%rip), %r11
    xorl %ecx, %ecx
.LmaximumCountclear_pid:
    cmpl tp_idcount(%rip), %ecx
    jge .LmaximumCountclear_done
    movl $0, (%r8,%rcx,4)
    movl tp_n(%rip), %eax
    movl %eax, (%r9,%rcx,4)
    movl $-1, (%r10,%rcx,4)
    movl %ecx, %edx
    shll $8, %edx
    xorl %eax, %eax
.LmaximumCountclear_cnt:
    cmpl tp_nb(%rip), %eax
    jge .LmaximumCountnext_pid
    movl %edx, %esi
    addl %eax, %esi
    movw $0, (%r11,%rsi,2)
    incl %eax
    jmp .LmaximumCountclear_cnt
.LmaximumCountnext_pid:
    incl %ecx
    jmp .LmaximumCountclear_pid
.LmaximumCountclear_done:
    # 统计初始数组
    leaq tp_id(%rip), %rbx
    xorl %ecx, %ecx
.LmaximumCountinit_nums:
    cmpl %r13d, %ecx
    jge .LmaximumCountinit_nums_done
    movl (%r12,%rcx,4), %eax
    movl (%rbx,%rax,4), %edx
    testl %edx, %edx
    js .LmaximumCountinit_next
    incl (%r8,%rdx,4)
    cmpl (%r9,%rdx,4), %ecx
    jge .LmaximumCountno_first
    movl %ecx, (%r9,%rdx,4)
.LmaximumCountno_first:
    cmpl (%r10,%rdx,4), %ecx
    jle .LmaximumCountno_last
    movl %ecx, (%r10,%rdx,4)
.LmaximumCountno_last:
    movl %ecx, %eax
    shrl $8, %eax
    movl %edx, %esi
    shll $8, %esi
    addl %eax, %esi
    incw (%r11,%rsi,2)
.LmaximumCountinit_next:
    incl %ecx
    jmp .LmaximumCountinit_nums
.LmaximumCountinit_nums_done:
    xorl %eax, %eax
    xorl %ecx, %ecx
.LmaximumCountcount_distinct:
    cmpl tp_idcount(%rip), %ecx
    jge .LmaximumCountdistinct_done
    cmpl $0, (%r8,%rcx,4)
    je .LmaximumCountdistinct_next
    incl %eax
.LmaximumCountdistinct_next:
    incl %ecx
    jmp .LmaximumCountcount_distinct
.LmaximumCountdistinct_done:
    movl %eax, tp_distinct(%rip)
    # 清空线段树
    leaq tp_smax(%rip), %r8
    leaq tp_slazy(%rip), %r9
    xorl %ecx, %ecx
    movl %r13d, %edx
    shll $2, %edx
.LmaximumCountclear_seg:
    cmpl %edx, %ecx
    jge .LmaximumCountclear_seg_done
    movl $0, (%r8,%rcx,4)
    movl $0, (%r9,%rcx,4)
    incl %ecx
    jmp .LmaximumCountclear_seg
.LmaximumCountclear_seg_done:
    # 初始化所有质数对应的区间
    xorl %ebx, %ebx
.LmaximumCountinit_interval:
    cmpl tp_idcount(%rip), %ebx
    jge .LmaximumCountinit_interval_done
    leaq tp_total(%rip), %r8
    cmpl $0, (%r8,%rbx,4)
    je .LmaximumCountinit_interval_next
    leaq tp_first(%rip), %r9
    movl (%r9,%rbx,4), %ecx
    leaq tp_last(%rip), %r10
    movl (%r10,%rbx,4), %edx
    cmpl %edx, %ecx
    jge .LmaximumCountinit_interval_next
    movl %edx, %r8d
    incl %ecx
    movl $1, %edi
    movl $1, %esi
    movl tp_n(%rip), %edx
    decl %edx
    movl $1, %r9d
    call tp_seg_add
.LmaximumCountinit_interval_next:
    incl %ebx
    jmp .LmaximumCountinit_interval
.LmaximumCountinit_interval_done:
    # 逐个处理查询
    xorl %ebx, %ebx
.LmaximumCountquery_loop:
    cmpl %r15d, %ebx
    jge .LmaximumCountquery_done
    movq (%r14,%rbx,8), %rax
    movl (%rax), %ecx
    movl 4(%rax), %edx
    movl (%r12,%rcx,4), %eax
    movl %edx, (%r12,%rcx,4)
    leaq tp_id(%rip), %r8
    movl (%r8,%rax,4), %esi  # old id
    movl (%r8,%rdx,4), %edi  # new id
    cmpl %edi, %esi
    je .LmaximumCountquery_store
    movl %esi, (%rsp)
    movl %edi, 4(%rsp)
    movl %ecx, 8(%rsp)
    # 从旧质数中删除 idx
    movl (%rsp), %esi
    testl %esi, %esi
    js .LmaximumCountadd_new
    leaq tp_first(%rip), %r8
    leaq tp_last(%rip), %r9
    movl (%r8,%rsi,4), %eax
    movl (%r9,%rsi,4), %edx
    cmpl %edx, %eax
    jge .LmaximumCountrm_no_interval
    movl %eax, %ecx
    incl %ecx
    movl %edx, %r8d
    movl $1, %edi
    movl $1, %esi
    movl tp_n(%rip), %edx
    decl %edx
    movl $-1, %r9d
    call tp_seg_add
.LmaximumCountrm_no_interval:
    movl (%rsp), %r11d
    movl 8(%rsp), %eax
    movl %eax, %edx
    shrl $8, %edx
    movl %r11d, %esi
    shll $8, %esi
    addl %edx, %esi
    leaq tp_counts(%rip), %r10
    decw (%r10,%rsi,2)
    leaq tp_total(%rip), %r8
    decl (%r8,%r11,4)
    cmpl $0, (%r8,%r11,4)
    jne .LmaximumCountrm_still_present
    leaq tp_first(%rip), %r9
    movl tp_n(%rip), %eax
    movl %eax, (%r9,%r11,4)
    leaq tp_last(%rip), %r9
    movl $-1, (%r9,%r11,4)
    decl tp_distinct(%rip)
    jmp .LmaximumCountadd_new
.LmaximumCountrm_still_present:
    leaq tp_first(%rip), %r9
    movl (%r9,%r11,4), %eax
    cmpl 8(%rsp), %eax
    jne .LmaximumCountrm_check_last
    movl %r11d, %edi
    call tp_find_first
    movl (%rsp), %r11d
    leaq tp_first(%rip), %r9
    movl %eax, (%r9,%r11,4)
.LmaximumCountrm_check_last:
    leaq tp_last(%rip), %r10
    movl (%r10,%r11,4), %eax
    cmpl 8(%rsp), %eax
    jne .LmaximumCountrm_readd
    movl %r11d, %edi
    call tp_find_last
    movl (%rsp), %r11d
    leaq tp_last(%rip), %r10
    movl %eax, (%r10,%r11,4)
.LmaximumCountrm_readd:
    leaq tp_first(%rip), %r8
    leaq tp_last(%rip), %r9
    movl (%r8,%r11,4), %eax
    movl (%r9,%r11,4), %edx
    cmpl %edx, %eax
    jge .LmaximumCountadd_new
    movl %eax, %ecx
    incl %ecx
    movl %edx, %r8d
    movl $1, %edi
    movl $1, %esi
    movl tp_n(%rip), %edx
    decl %edx
    movl $1, %r9d
    call tp_seg_add
.LmaximumCountadd_new:
    movl 4(%rsp), %r11d
    testl %r11d, %r11d
    js .LmaximumCountquery_store
    leaq tp_total(%rip), %r8
    cmpl $0, (%r8,%r11,4)
    je .LmaximumCountnew_no_old_interval
    leaq tp_first(%rip), %r9
    leaq tp_last(%rip), %r10
    movl (%r9,%r11,4), %eax
    movl (%r10,%r11,4), %edx
    cmpl %edx, %eax
    jge .LmaximumCountnew_no_old_interval
    movl %eax, %ecx
    incl %ecx
    movl %edx, %r8d
    movl $1, %edi
    movl $1, %esi
    movl tp_n(%rip), %edx
    decl %edx
    movl $-1, %r9d
    call tp_seg_add
.LmaximumCountnew_no_old_interval:
    movl 4(%rsp), %r11d
    movl 8(%rsp), %eax
    movl %eax, %edx
    shrl $8, %edx
    movl %r11d, %esi
    shll $8, %esi
    addl %edx, %esi
    leaq tp_counts(%rip), %r10
    incw (%r10,%rsi,2)
    leaq tp_total(%rip), %r8
    incl (%r8,%r11,4)
    cmpl $1, (%r8,%r11,4)
    jne .LmaximumCountnew_exists
    leaq tp_first(%rip), %r9
    movl %eax, (%r9,%r11,4)
    leaq tp_last(%rip), %r9
    movl %eax, (%r9,%r11,4)
    incl tp_distinct(%rip)
    jmp .LmaximumCountnew_add_interval
.LmaximumCountnew_exists:
    leaq tp_first(%rip), %r9
    cmpl (%r9,%r11,4), %eax
    jge .LmaximumCountnew_no_min
    movl %eax, (%r9,%r11,4)
.LmaximumCountnew_no_min:
    leaq tp_last(%rip), %r10
    cmpl (%r10,%r11,4), %eax
    jle .LmaximumCountnew_add_interval
    movl %eax, (%r10,%r11,4)
.LmaximumCountnew_add_interval:
    leaq tp_first(%rip), %r8
    leaq tp_last(%rip), %r9
    movl (%r8,%r11,4), %eax
    movl (%r9,%r11,4), %edx
    cmpl %edx, %eax
    jge .LmaximumCountquery_store
    movl %eax, %ecx
    incl %ecx
    movl %edx, %r8d
    movl $1, %edi
    movl $1, %esi
    movl tp_n(%rip), %edx
    decl %edx
    movl $1, %r9d
    call tp_seg_add
.LmaximumCountquery_store:
    movl tp_distinct(%rip), %eax
    leaq tp_smax(%rip), %r8
    addl 4(%r8), %eax
    leaq tp_out(%rip), %r9
    movl %eax, (%r9,%rbx,4)
    incl %ebx
    jmp .LmaximumCountquery_loop
.LmaximumCountquery_done:
    movq tp_retsize(%rip), %rax
    movl %r15d, (%rax)
    leaq tp_out(%rip), %rax
    addq $16, %rsp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

