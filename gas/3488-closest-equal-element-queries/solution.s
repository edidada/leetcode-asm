# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3488. Closest Equal Element Queries
    # int *solveQueries(int *nums, int numsSize, int *queries,
    #                   int queriesSize, int *returnSize)
    # 把下标按 (值, 下标) 排序，相同值的下标在排序数组中连续且递增。
    # 对每个查询在所属值块内二分定位，比较环形相邻的两个同值下标。
    #
    # System V AMD64 ABI:
    #   rdi = nums, esi = numsSize, rdx = queries, ecx = queriesSize, r8 = returnSize
    .bss
    .balign 4
ce_idx:
    .zero 100005 * 4
ce_tmp:
    .zero 100005 * 4
ce_out:
    .zero 100005 * 4
    .text
    .globl solveQueries
solveQueries:
    pushq %rbx
    pushq %rbp
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    subq $48, %rsp
    movq %r8, (%rsp)  # returnSize 指针
    movq %rdi, %r12  # nums
    movl %esi, %r13d  # n
    movq %rdx, %r14  # queries
    movl %ecx, %r15d  # queriesSize
    leaq ce_idx(%rip), %rbx
    leaq ce_tmp(%rip), %rbp
    # idx[i] = i
    xorl %ecx, %ecx
.LsolveQueriesinit:
    cmpl %r13d, %ecx
    jge .LsolveQueriesinit_done
    movl %ecx, (%rbx,%rcx,4)
    incl %ecx
    jmp .LsolveQueriesinit
.LsolveQueriesinit_done:
    movl $1, 32(%rsp)  # width = 1
.LsolveQueriesouter:
    movl 32(%rsp), %r9d  # width
    cmpl %r13d, %r9d
    jge .LsolveQueriessorted
    xorl %r10d, %r10d  # left = 0
.LsolveQueriesseg:
    movl 32(%rsp), %r9d  # width
    cmpl %r13d, %r10d
    jge .LsolveQueriespass_done
    leal (%r10d,%r9d,1), %r11d  # mid
    cmpl %r13d, %r11d
    jle .LsolveQueriesmid_ok
    movl %r13d, %r11d
.LsolveQueriesmid_ok:
    leal (%r11d,%r9d,1), %edx  # right
    cmpl %r13d, %edx
    jle .LsolveQueriesright_ok
    movl %r13d, %edx
.LsolveQueriesright_ok:
    movl %r10d, %esi  # i = left
    movl %r11d, %edi  # j = mid
    movl %r10d, %r8d  # k = left
.LsolveQueriesmerge_loop:
    cmpl %r11d, %esi
    jge .LsolveQueriescopy_j
    cmpl %edx, %edi
    jge .LsolveQueriescopy_i
    movl (%rbx,%rsi,4), %eax  # a = idx[i]
    movl (%rbx,%rdi,4), %ecx  # b = idx[j]
    movl (%r12,%rax,4), %r9d  # nums[a]
    movl (%r12,%rcx,4), %r10d  # nums[b]
    cmpl %r10d, %r9d
    jl .LsolveQueriestake_i
    jg .LsolveQueriestake_j
    cmpl %ecx, %eax
    jl .LsolveQueriestake_i
.LsolveQueriestake_j:
    movl %ecx, (%rbp,%r8,4)
    incl %edi
    jmp .LsolveQueriesmerge_next
.LsolveQueriestake_i:
    movl %eax, (%rbp,%r8,4)
    incl %esi
.LsolveQueriesmerge_next:
    incl %r8d
    jmp .LsolveQueriesmerge_loop
.LsolveQueriescopy_i:
    cmpl %r11d, %esi
    jge .LsolveQueriesseg_done
    movl (%rbx,%rsi,4), %eax
    movl %eax, (%rbp,%r8,4)
    incl %esi
    incl %r8d
    jmp .LsolveQueriescopy_i
.LsolveQueriescopy_j:
    cmpl %edx, %edi
    jge .LsolveQueriesseg_done
    movl (%rbx,%rdi,4), %eax
    movl %eax, (%rbp,%r8,4)
    incl %edi
    incl %r8d
    jmp .LsolveQueriescopy_j
.LsolveQueriesseg_done:
    movl %edx, %r10d  # left = right
    jmp .LsolveQueriesseg
.LsolveQueriespass_done:
    xorl %ecx, %ecx
.LsolveQueriescopy_pass:
    cmpl %r13d, %ecx
    jge .LsolveQueriescopied
    movl (%rbp,%rcx,4), %eax
    movl %eax, (%rbx,%rcx,4)
    incl %ecx
    jmp .LsolveQueriescopy_pass
.LsolveQueriescopied:
    movl 32(%rsp), %eax
    shll $1, %eax
    movl %eax, 32(%rsp)
    jmp .LsolveQueriesouter
.LsolveQueriessorted:
    leaq ce_out(%rip), %r11
    xorl %ecx, %ecx
.LsolveQueriesclear_out:
    cmpl %r15d, %ecx
    jge .LsolveQueriesquery_setup
    movl $0, (%r11,%rcx,4)
    incl %ecx
    jmp .LsolveQueriesclear_out
.LsolveQueriesquery_setup:
    xorl %ebp, %ebp  # 查询下标
.LsolveQueriesquery_loop:
    cmpl %r15d, %ebp
    jge .LsolveQueriesfinish
    movl (%r14,%rbp,4), %eax  # q
    movslq %eax, %rax
    movl (%r12,%rax,4), %r10d  # v = nums[q]
    # lo = lower_bound(value >= v)
    xorl %esi, %esi
    movl %r13d, %edi
.LsolveQuerieslo_loop:
    cmpl %edi, %esi
    jge .LsolveQuerieslo_done
    leal (%rsi,%rdi,1), %ecx
    sarl $1, %ecx
    movslq %ecx, %rcx
    movl (%rbx,%rcx,4), %edx
    movslq %edx, %rdx
    movl (%r12,%rdx,4), %r9d
    cmpl %r10d, %r9d
    jl .LsolveQuerieslo_right
    movl %ecx, %edi
    jmp .LsolveQuerieslo_loop
.LsolveQuerieslo_right:
    leal 1(%rcx), %esi
    jmp .LsolveQuerieslo_loop
.LsolveQuerieslo_done:
    movl %esi, 40(%rsp)  # lo
    # hi = upper_bound(value > v)
    movl %r13d, %edi
.LsolveQuerieshi_loop:
    cmpl %edi, %esi
    jge .LsolveQuerieshi_done
    leal (%rsi,%rdi,1), %ecx
    sarl $1, %ecx
    movslq %ecx, %rcx
    movl (%rbx,%rcx,4), %edx
    movslq %edx, %rdx
    movl (%r12,%rdx,4), %r9d
    cmpl %r10d, %r9d
    jle .LsolveQuerieshi_right
    movl %ecx, %edi
    jmp .LsolveQuerieshi_loop
.LsolveQuerieshi_right:
    leal 1(%rcx), %esi
    jmp .LsolveQuerieshi_loop
.LsolveQuerieshi_done:
    movl %edi, %r8d  # hi
    # 在 [lo, hi) 内二分查找 q
    movl 40(%rsp), %esi
    movl %r8d, %edi
.LsolveQueriespos_loop:
    cmpl %edi, %esi
    jge .LsolveQueriespos_done
    leal (%rsi,%rdi,1), %ecx
    sarl $1, %ecx
    movslq %ecx, %rcx
    movl (%rbx,%rcx,4), %edx
    cmpl %eax, %edx
    jl .LsolveQueriespos_right
    movl %ecx, %edi
    jmp .LsolveQueriespos_loop
.LsolveQueriespos_right:
    leal 1(%rcx), %esi
    jmp .LsolveQueriespos_loop
.LsolveQueriespos_done:
    # esi = 块内位置
    movl %r8d, %ecx
    subl 40(%rsp), %ecx  # 块大小
    cmpl $1, %ecx
    jle .LsolveQueriesno_other
    # prev
    movl 40(%rsp), %edi  # lo
    cmpl %edi, %esi
    jle .LsolveQueriesprev_wrap
    leal -1(%rsi), %ecx
    movslq %ecx, %rcx
    movl (%rbx,%rcx,4), %edx
    jmp .LsolveQueriesprev_done
.LsolveQueriesprev_wrap:
    leal -1(%r8d), %ecx
    movslq %ecx, %rcx
    movl (%rbx,%rcx,4), %edx
.LsolveQueriesprev_done:
    # next
    leal 1(%rsi), %ecx
    cmpl %r8d, %ecx
    jge .LsolveQueriesnext_wrap
    movslq %ecx, %rcx
    movl (%rbx,%rcx,4), %ecx
    jmp .LsolveQueriesnext_done
.LsolveQueriesnext_wrap:
    movl 40(%rsp), %ecx
    movslq %ecx, %rcx
    movl (%rbx,%rcx,4), %ecx
.LsolveQueriesnext_done:
    # d1 = (q - prev + n) % n
    movl %eax, %r9d
    subl %edx, %r9d
    jge .LsolveQueriesd1_ok
    addl %r13d, %r9d
.LsolveQueriesd1_ok:
    # d2 = (next - q + n) % n
    movl %ecx, %edx
    subl %eax, %edx
    jge .LsolveQueriesd2_ok
    addl %r13d, %edx
.LsolveQueriesd2_ok:
    cmpl %edx, %r9d
    jle .LsolveQueriesstore
    movl %edx, %r9d
.LsolveQueriesstore:
    movl %r9d, (%r11,%rbp,4)
    jmp .LsolveQueriesnext_query
.LsolveQueriesno_other:
    movl $-1, (%r11,%rbp,4)
.LsolveQueriesnext_query:
    incl %ebp
    jmp .LsolveQueriesquery_loop
.LsolveQueriesfinish:
    movq (%rsp), %r8
    movl %r15d, (%r8)
    movq %r11, %rax
    addq $48, %rsp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbp
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

