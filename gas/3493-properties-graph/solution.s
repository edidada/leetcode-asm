# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3493. Properties Graph
    # int numberOfComponents(int **properties, int propertiesSize,
    #                        int *propertiesColSize, int k)
    # 每行的不同属性排序后做双指针求交集大小，交集 >= k 则并查集合并。
    #
    # System V AMD64 ABI:
    #   rdi = properties, esi = propertiesSize, rdx = propertiesColSize, ecx = k
    .bss
    .balign 4
pg_sorted:
    .zero 10000 * 4
pg_parent:
    .zero 100 * 4
pg_rank:
    .zero 100 * 4
    .text
    .globl numberOfComponents
numberOfComponents:
    pushq %rbx
    pushq %rbp
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    subq $8, %rsp
    movq %rdi, %r12  # properties
    movl %esi, %r13d  # n
    movq %rdx, %r14  # colSize
    movl %ecx, %r15d  # k
    leaq pg_sorted(%rip), %rbx
    # 复制并排序每一行
    xorl %ebp, %ebp
.LnumberOfComponentssort_rows:
    cmpl %r13d, %ebp
    jge .LnumberOfComponentsrows_done
    movq (%r12,%rbp,8), %rax  # row 指针
    movslq %ebp, %rcx
    imulq $100, %rcx
    leaq (%rbx,%rcx,4), %r8  # dest = sorted + i*100
    movl (%r14,%rbp,4), %r9d  # m
    xorl %edx, %edx
.LnumberOfComponentscopy_row:
    cmpl %r9d, %edx
    jge .LnumberOfComponentscopy_done
    movl (%rax,%rdx,4), %ecx
    movl %ecx, (%r8,%rdx,4)
    incl %edx
    jmp .LnumberOfComponentscopy_row
.LnumberOfComponentscopy_done:
    movl $1, %edx
.LnumberOfComponentsins_outer:
    cmpl %r9d, %edx
    jge .LnumberOfComponentsrow_sorted
    movl (%r8,%rdx,4), %ecx  # key
    movl %edx, %esi
    decl %esi
.LnumberOfComponentsins_inner:
    cmpl $0, %esi
    jl .LnumberOfComponentsins_place
    movl (%r8,%rsi,4), %eax
    cmpl %ecx, %eax
    jle .LnumberOfComponentsins_place
    movl %eax, 4(%r8,%rsi,4)
    decl %esi
    jmp .LnumberOfComponentsins_inner
.LnumberOfComponentsins_place:
    leal 1(%rsi), %eax
    movslq %eax, %rax
    movl %ecx, (%r8,%rax,4)
    incl %edx
    jmp .LnumberOfComponentsins_outer
.LnumberOfComponentsrow_sorted:
    incl %ebp
    jmp .LnumberOfComponentssort_rows
.LnumberOfComponentsrows_done:
    # 并查集初始化
    leaq pg_parent(%rip), %r10
    leaq pg_rank(%rip), %r11
    xorl %ecx, %ecx
.LnumberOfComponentsdsu_init:
    cmpl %r13d, %ecx
    jge .LnumberOfComponentspairs
    movl %ecx, (%r10,%rcx,4)
    movl $0, (%r11,%rcx,4)
    incl %ecx
    jmp .LnumberOfComponentsdsu_init
.LnumberOfComponentspairs:
    xorl %ebp, %ebp  # i
.LnumberOfComponentsouter_i:
    cmpl %r13d, %ebp
    jge .LnumberOfComponentscount
    leal 1(%rbp), %edi  # j
.LnumberOfComponentsinner_j:
    cmpl %r13d, %edi
    jge .LnumberOfComponentsnext_i
    movl %edi, (%rsp)  # 保存 j
    movslq %ebp, %rax
    imulq $100, %rax
    leaq (%rbx,%rax,4), %r8  # sorted[i]
    movslq %edi, %rcx
    imulq $100, %rcx
    leaq (%rbx,%rcx,4), %r9  # sorted[j]
    movl (%r14,%rbp,4), %esi  # lenA
    movl (%r14,%rdi,4), %edx  # lenB
    xorl %eax, %eax  # p
    xorl %ecx, %ecx  # q
    xorl %edi, %edi  # 交集大小
.LnumberOfComponentsintersect:
    cmpl %esi, %eax
    jge .LnumberOfComponentsinter_done
    cmpl %edx, %ecx
    jge .LnumberOfComponentsinter_done
    movl (%r8,%rax,4), %r10d
    movl (%r9,%rcx,4), %r11d
    cmpl %r11d, %r10d
    jl .LnumberOfComponentsadv_p
    jg .LnumberOfComponentsadv_q
    incl %edi  # 找到一个公共不同值
    movl %r10d, %r11d
.LnumberOfComponentsskip_a:
    cmpl %esi, %eax
    jge .LnumberOfComponentsskip_b
    cmpl %r11d, (%r8,%rax,4)
    jne .LnumberOfComponentsskip_b
    incl %eax
    jmp .LnumberOfComponentsskip_a
.LnumberOfComponentsskip_b:
    cmpl %edx, %ecx
    jge .LnumberOfComponentsinter_check
    cmpl %r11d, (%r9,%rcx,4)
    jne .LnumberOfComponentsinter_check
    incl %ecx
    jmp .LnumberOfComponentsskip_b
.LnumberOfComponentsinter_check:
    cmpl %r15d, %edi
    jge .LnumberOfComponentsinter_done
    jmp .LnumberOfComponentsintersect
.LnumberOfComponentsadv_p:
    incl %eax
    jmp .LnumberOfComponentsintersect
.LnumberOfComponentsadv_q:
    incl %ecx
    jmp .LnumberOfComponentsintersect
.LnumberOfComponentsinter_done:
    cmpl %r15d, %edi
    jl .LnumberOfComponentsnext_j
    # union(i, j)
    leaq pg_parent(%rip), %r10
    leaq pg_rank(%rip), %r11
    movl %ebp, %eax
.LnumberOfComponentsfind_i:
    movl (%r10,%rax,4), %ecx
    cmpl %eax, %ecx
    je .LnumberOfComponentsfind_i_done
    movl (%r10,%rcx,4), %edx
    movl %edx, (%r10,%rax,4)
    movl %ecx, %eax
    jmp .LnumberOfComponentsfind_i
.LnumberOfComponentsfind_i_done:
    movl %eax, %esi  # root i
    movl (%rsp), %eax
.LnumberOfComponentsfind_j:
    movl (%r10,%rax,4), %ecx
    cmpl %eax, %ecx
    je .LnumberOfComponentsfind_j_done
    movl (%r10,%rcx,4), %edx
    movl %edx, (%r10,%rax,4)
    movl %ecx, %eax
    jmp .LnumberOfComponentsfind_j
.LnumberOfComponentsfind_j_done:
    cmpl %eax, %esi
    je .LnumberOfComponentsnext_j
    movl (%r11,%rsi,4), %ecx
    movl (%r11,%rax,4), %edx
    cmpl %edx, %ecx
    jl .LnumberOfComponentsattach_i
    movl %esi, (%r10,%rax,4)
    je .LnumberOfComponentsinc_rank
    jmp .LnumberOfComponentsnext_j
.LnumberOfComponentsattach_i:
    movl %eax, (%r10,%rsi,4)
    jmp .LnumberOfComponentsnext_j
.LnumberOfComponentsinc_rank:
    incl %ecx
    movl %ecx, (%r11,%rsi,4)
.LnumberOfComponentsnext_j:
    movl (%rsp), %edi
    incl %edi
    jmp .LnumberOfComponentsinner_j
.LnumberOfComponentsnext_i:
    incl %ebp
    jmp .LnumberOfComponentsouter_i
.LnumberOfComponentscount:
    leaq pg_parent(%rip), %r10
    xorl %edi, %edi
    xorl %ebp, %ebp
.LnumberOfComponentscount_loop:
    cmpl %r13d, %ebp
    jge .LnumberOfComponentsret
    cmpl %ebp, (%r10,%rbp,4)
    jne .LnumberOfComponentscount_next
    incl %edi
.LnumberOfComponentscount_next:
    incl %ebp
    jmp .LnumberOfComponentscount_loop
.LnumberOfComponentsret:
    movl %edi, %eax
    addq $8, %rsp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbp
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

