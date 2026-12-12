# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3727. Maximum Alternating Sum of Squares
    # long long maxAlternatingSum(int* nums, int numsSize)
    #
    .bss
    .balign 8
sq7:
    .zero 100005 * 8
    .text
    .globl maxAlternatingSum
maxAlternatingSum:
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    leaq sq7(%rip), %rbx
    movl %esi, %r12d
    xorl %ecx, %ecx
.LmaxAlternatingSumcp:
    cmpl %r12d, %ecx
    jge .LmaxAlternatingSumcpd
    movslq %ecx, %rax
    movslq (%rdi,%rax,4), %rdx
    imulq %rdx, %rdx
    movq %rdx, (%rbx,%rax,8)
    incl %ecx
    jmp .LmaxAlternatingSumcp
.LmaxAlternatingSumcpd:
    movq %rbx, %rdi
    movl %r12d, %esi
    call sort_u64
    movl %r12d, %eax
    incl %eax
    shrl $1, %eax
    movl %eax, %r13d
    movl %r12d, %ecx
    subl %r13d, %ecx
    xorq %r14, %r14
    xorl %edx, %edx
.LmaxAlternatingSumsum:
    cmpl %ecx, %edx
    jge .LmaxAlternatingSumsumd
    movslq %edx, %rax
    subq (%rbx,%rax,8), %r14
    incl %edx
    jmp .LmaxAlternatingSumsum
.LmaxAlternatingSumsumd:
    cmpl %r12d, %edx
    jge .LmaxAlternatingSumfin
    movslq %edx, %rax
    addq (%rbx,%rax,8), %r14
    incl %edx
    jmp .LmaxAlternatingSumsumd
.LmaxAlternatingSumfin:
    movq %r14, %rax
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    ret
    # ---- 内部排序：uint64 升序（堆排序），rdi = 数组，esi = 长度 ----
sort_u64:
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    movq %rdi, %rbx
    movl %esi, %r12d
    movl %r12d, %r13d
    sarl $1, %r13d
.Lsort_u64build:
    decl %r13d
    js .Lsort_u64bd
    movl %r13d, %r14d
    movl %r12d, %r15d
    call .Lsort_u64sift
    jmp .Lsort_u64build
.Lsort_u64bd:
    movl %r12d, %r13d
    decl %r13d
.Lsort_u64sort:
    cmpl $0, %r13d
    jle .Lsort_u64done
    movslq %r13d, %rax
    movq (%rbx), %rcx
    movq (%rbx,%rax,8), %rdx
    movq %rdx, (%rbx)
    movq %rcx, (%rbx,%rax,8)
    movl $0, %r14d
    movl %r13d, %r15d
    call .Lsort_u64sift
    decl %r13d
    jmp .Lsort_u64sort
.Lsort_u64done:
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    ret
.Lsort_u64sift:
    movl %r14d, %eax
    addl %eax, %eax
    incl %eax
    cmpl %r15d, %eax
    jge .Lsort_u64sret
    movl %eax, %r8d
    leal 1(%rax), %ecx
    cmpl %r15d, %ecx
    jge .Lsort_u64noc
    movslq %eax, %rdx
    movq (%rbx,%rdx,8), %r9
    movslq %ecx, %rdx
    movq (%rbx,%rdx,8), %r10
    cmpq %r9, %r10
    jbe .Lsort_u64noc
    movl %ecx, %r8d
.Lsort_u64noc:
    movslq %r14d, %rdx
    movq (%rbx,%rdx,8), %r9
    movslq %r8d, %rdx
    movq (%rbx,%rdx,8), %r10
    cmpq %r9, %r10
    jbe .Lsort_u64sret
    movslq %r14d, %rdx
    movq (%rbx,%rdx,8), %rcx
    movq %r10, (%rbx,%rdx,8)
    movslq %r8d, %rdx
    movq %rcx, (%rbx,%rdx,8)
    movl %r8d, %r14d
    jmp .Lsort_u64sift
.Lsort_u64sret:
    ret
    .section .note.GNU-stack,"",@progbits

