# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3288. Length of the Longest Increasing Path
    # int maxPathLength(int **coordinates, int coordinatesSize,
    #                   int *coordinatesColSize, int k)
    # 按 x 升序排序，O(n^2) 求以每个点结尾/开头的严格递增链长；
    # 过锚点 k 的最长链 = f[k] + g[k] - 1。
    #
    # System V AMD64 ABI: rdi = coordinates, esi = coordinatesSize,
    #                     rdx = coordinatesColSize, ecx = k, 返回值 eax
    .bss
    .balign 16
lp_x:
    .zero 100000 * 4
lp_y:
    .zero 100000 * 4
lp_id:
    .zero 100000 * 4
lp_f:
    .zero 100000 * 4
lp_g:
    .zero 100000 * 4
lp_n:
    .zero 1 * 4
lp_k:
    .zero 1 * 4
    .text
    # eax = 1 当且仅当 (x[i],y[i]) 排序后应排在 (x[j],y[j]) 之后
lp_greater:
    leaq lp_x(%rip), %r8
    movslq %edi, %r9
    movslq %esi, %r10
    movl (%r8,%r9,4), %eax
    cmpl (%r8,%r10,4), %eax
    jg .Llp_greateryes
    jl .Llp_greaterno
    leaq lp_y(%rip), %r8
    movl (%r8,%r9,4), %eax
    cmpl (%r8,%r10,4), %eax
    jg .Llp_greateryes
.Llp_greaterno:
    xorl %eax, %eax
    ret
.Llp_greateryes:
    movl $1, %eax
    ret
    # 大顶堆下滤（排序键 x 升序、y 升序）：edi = root, esi = end
sift_lp:
    pushq %rbx
    pushq %r12
    pushq %r13
    movl %edi, %r12d
    movl %esi, %r13d
.Lsift_lploop:
    leal 1(%r12,%r12,1), %ebx
    cmpl %r13d, %ebx
    jg .Lsift_lpdone
    leal 1(%rbx), %eax
    cmpl %r13d, %eax
    jg .Lsift_lphave
    movl %eax, %edi
    movl %ebx, %esi
    call lp_greater
    testl %eax, %eax
    jz .Lsift_lphave
    incl %ebx
.Lsift_lphave:
    movl %ebx, %edi
    movl %r12d, %esi
    call lp_greater
    testl %eax, %eax
    jz .Lsift_lpdone
    leaq lp_x(%rip), %r8
    leaq lp_y(%rip), %r9
    leaq lp_id(%rip), %r10
    movslq %r12d, %rdi
    movslq %ebx, %rsi
    movl (%r8,%rdi,4), %eax
    movl (%r8,%rsi,4), %ecx
    movl %ecx, (%r8,%rdi,4)
    movl %eax, (%r8,%rsi,4)
    movl (%r9,%rdi,4), %eax
    movl (%r9,%rsi,4), %ecx
    movl %ecx, (%r9,%rdi,4)
    movl %eax, (%r9,%rsi,4)
    movl (%r10,%rdi,4), %eax
    movl (%r10,%rsi,4), %ecx
    movl %ecx, (%r10,%rdi,4)
    movl %eax, (%r10,%rsi,4)
    movl %ebx, %r12d
    jmp .Lsift_lploop
.Lsift_lpdone:
    popq %r13
    popq %r12
    popq %rbx
    ret
    .globl maxPathLength
maxPathLength:
    pushq %rbp
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    movq %rdi, %r12  # coordinates
    movl %esi, %r13d  # n
    movl %esi, lp_n(%rip)
    movl %ecx, lp_k(%rip)
    cmpl $1, %r13d
    jle .LmaxPathLengthone
    leaq lp_x(%rip), %rdi
    leaq lp_y(%rip), %r8
    leaq lp_id(%rip), %r9
    xorl %ecx, %ecx
.LmaxPathLengthcopy:
    cmpl %r13d, %ecx
    jge .LmaxPathLengthcopied
    movq (%r12,%rcx,8), %rax
    movl (%rax), %edx
    movl %edx, (%rdi,%rcx,4)
    movl 4(%rax), %edx
    movl %edx, (%r8,%rcx,4)
    movl %ecx, (%r9,%rcx,4)
    incl %ecx
    jmp .LmaxPathLengthcopy
.LmaxPathLengthcopied:
    leaq lp_f(%rip), %rdi
    xorl %eax, %eax
    movl %r13d, %ecx
    rep stosl
    leaq lp_g(%rip), %rdi
    xorl %eax, %eax
    movl %r13d, %ecx
    rep stosl
    # heapsort
    movl %r13d, %r15d
    subl $2, %r15d
    sarl $1, %r15d
.LmaxPathLengthbuild:
    testl %r15d, %r15d
    js .LmaxPathLengthbd
    movl %r15d, %edi
    leal -1(%r13), %esi
    call sift_lp
    decl %r15d
    jmp .LmaxPathLengthbuild
.LmaxPathLengthbd:
    movl %r13d, %r15d
    decl %r15d
.LmaxPathLengthext:
    testl %r15d, %r15d
    jle .LmaxPathLengthsorted
    leaq lp_x(%rip), %r8
    leaq lp_y(%rip), %r9
    leaq lp_id(%rip), %r10
    movslq %r15d, %rax
    xorl %ecx, %ecx
    movl (%r8), %edx
    movl (%r8,%rax,4), %esi
    movl %esi, (%r8)
    movl %edx, (%r8,%rax,4)
    movl (%r9), %edx
    movl (%r9,%rax,4), %esi
    movl %esi, (%r9)
    movl %edx, (%r9,%rax,4)
    movl (%r10), %edx
    movl (%r10,%rax,4), %esi
    movl %esi, (%r10)
    movl %edx, (%r10,%rax,4)
    decl %r15d
    xorl %edi, %edi
    movl %r15d, %esi
    call sift_lp
    jmp .LmaxPathLengthext
.LmaxPathLengthsorted:
    leaq lp_x(%rip), %rbx
    leaq lp_y(%rip), %rbp
    # f：以 i 结尾的最长严格递增链
    leaq lp_f(%rip), %r12
    xorl %r14d, %r14d
.LmaxPathLengthf_outer:
    cmpl lp_n(%rip), %r14d
    jge .LmaxPathLengthf_done
    movl $1, %r10d
    xorl %r15d, %r15d
.LmaxPathLengthf_inner:
    cmpl %r14d, %r15d
    jge .LmaxPathLengthf_store
    movslq %r15d, %rax
    movslq %r14d, %rcx
    movl (%rbx,%rax,4), %edx
    cmpl (%rbx,%rcx,4), %edx
    jge .LmaxPathLengthf_next
    movl (%rbp,%rax,4), %edx
    cmpl (%rbp,%rcx,4), %edx
    jge .LmaxPathLengthf_next
    movl (%r12,%rax,4), %edx
    incl %edx
    cmpl %r10d, %edx
    jle .LmaxPathLengthf_next
    movl %edx, %r10d
.LmaxPathLengthf_next:
    incl %r15d
    jmp .LmaxPathLengthf_inner
.LmaxPathLengthf_store:
    movslq %r14d, %rax
    movl %r10d, (%r12,%rax,4)
    incl %r14d
    jmp .LmaxPathLengthf_outer
.LmaxPathLengthf_done:
    # g：从 i 开始的最长严格递增链
    leaq lp_g(%rip), %r13
    movl lp_n(%rip), %r14d
    decl %r14d
.LmaxPathLengthg_outer:
    testl %r14d, %r14d
    js .LmaxPathLengthg_done
    movl $1, %r10d
    leal 1(%r14), %r15d
.LmaxPathLengthg_inner:
    cmpl lp_n(%rip), %r15d
    jge .LmaxPathLengthg_store
    movslq %r15d, %rax
    movslq %r14d, %rcx
    movl (%rbx,%rax,4), %edx
    cmpl (%rbx,%rcx,4), %edx
    jle .LmaxPathLengthg_next
    movl (%rbp,%rax,4), %edx
    cmpl (%rbp,%rcx,4), %edx
    jle .LmaxPathLengthg_next
    movl (%r13,%rax,4), %edx
    incl %edx
    cmpl %r10d, %edx
    jle .LmaxPathLengthg_next
    movl %edx, %r10d
.LmaxPathLengthg_next:
    incl %r15d
    jmp .LmaxPathLengthg_inner
.LmaxPathLengthg_store:
    movslq %r14d, %rax
    movl %r10d, (%r13,%rax,4)
    decl %r14d
    jmp .LmaxPathLengthg_outer
.LmaxPathLengthg_done:
    leaq lp_id(%rip), %rdi
    movslq lp_k(%rip), %rcx
    xorl %r14d, %r14d
.LmaxPathLengthfind:
    cmpl %ecx, (%rdi,%r14,4)
    je .LmaxPathLengthfound
    incl %r14d
    jmp .LmaxPathLengthfind
.LmaxPathLengthfound:
    movslq %r14d, %rax
    movl (%r12,%rax,4), %edx
    addl (%r13,%rax,4), %edx
    decl %edx
    movl %edx, %eax
    jmp .LmaxPathLengthout
.LmaxPathLengthone:
    movl $1, %eax
.LmaxPathLengthout:
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    popq %rbp
    ret
    .section .note.GNU-stack,"",@progbits

