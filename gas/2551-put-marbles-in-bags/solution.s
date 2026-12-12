# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 2551. Put Marbles in Bags
    # long long putMarbles(int* weights, int weightsSize, int k)
    #
    # 每种切法的总代价差 = 所选的 k-1 条相邻缝隙的 weights[i]+weights[i+1] 之和。
    # 因此答案 = 最大的 k-1 条缝隙和 - 最小的 k-1 条缝隙和。
    .bss
psum:
    .zero 100005 * 4
    .text
    .globl putMarbles
putMarbles:
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    movq %rdi, %rbx
    movl %esi, %r12d  # n
    movl %edx, %r13d  # k
    cmpl $1, %r13d
    jg .LputMarblesgo
    xorl %eax, %eax
    jmp .LputMarblesret
.LputMarblesgo:
    # psum[i] = w[i] + w[i+1]
    leaq psum(%rip), %rdi
    movl $0, %ecx
    movl %r12d, %r14d
    decl %r14d  # n-1
.LputMarblesb:
    cmpl %r14d, %ecx
    jge .LputMarblesbd
    movslq %ecx, %rax
    movl (%rbx,%rax,4), %edx
    addl 4(%rbx,%rax,4), %edx
    movl %edx, (%rdi,%rax,4)
    incl %ecx
    jmp .LputMarblesb
.LputMarblesbd:
    leaq psum(%rip), %rdi
    movl %r14d, %esi
    call sort_i32
    # 最小 k-1 个之和 -> r10，最大 k-1 个之和 -> rsi
    leaq psum(%rip), %rdi
    xorq %r10, %r10
    xorq %rsi, %rsi
    movl %r13d, %r9d
    decl %r9d  # k-1
    xorl %ecx, %ecx
.LputMarbleslo:
    cmpl %r9d, %ecx
    jge .LputMarbleslod
    movslq %ecx, %rdx
    movslq (%rdi,%rdx,4), %r8
    addq %r8, %r10
    incl %ecx
    jmp .LputMarbleslo
.LputMarbleslod:
    xorl %ecx, %ecx
.LputMarbleshi:
    cmpl %r9d, %ecx
    jge .LputMarbleshid
    movl %r14d, %edx
    decl %edx
    subl %ecx, %edx
    movslq %edx, %rdx
    movslq (%rdi,%rdx,4), %r8
    addq %r8, %rsi
    incl %ecx
    jmp .LputMarbleshi
.LputMarbleshid:
    movq %rsi, %rax
    subq %r10, %rax
.LputMarblesret:
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    ret
    # ---- 内部排序：int32 升序（堆排序），rdi = 数组，esi = 长度 ----
sort_i32:
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    movq %rdi, %rbx
    movl %esi, %r12d
    movl %r12d, %r13d
    sarl $1, %r13d
.Lsort_i32build:
    decl %r13d
    js .Lsort_i32bd
    movl %r13d, %r14d
    movl %r12d, %r15d
    call .Lsort_i32sift
    jmp .Lsort_i32build
.Lsort_i32bd:
    movl %r12d, %r13d
    decl %r13d
.Lsort_i32sort:
    cmpl $0, %r13d
    jle .Lsort_i32done
    movslq %r13d, %rax
    movl (%rbx), %ecx
    movl (%rbx,%rax,4), %edx
    movl %edx, (%rbx)
    movl %ecx, (%rbx,%rax,4)
    movl $0, %r14d
    movl %r13d, %r15d
    call .Lsort_i32sift
    decl %r13d
    jmp .Lsort_i32sort
.Lsort_i32done:
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    ret
.Lsort_i32sift:
    movl %r14d, %eax
    addl %eax, %eax
    incl %eax
    cmpl %r15d, %eax
    jge .Lsort_i32sret
    movl %eax, %r8d
    leal 1(%rax), %ecx
    cmpl %r15d, %ecx
    jge .Lsort_i32noc
    movslq %eax, %rdx
    movl (%rbx,%rdx,4), %r9d
    movslq %ecx, %rdx
    movl (%rbx,%rdx,4), %r10d
    cmpl %r9d, %r10d
    jle .Lsort_i32noc
    movl %ecx, %r8d
.Lsort_i32noc:
    movslq %r14d, %rdx
    movl (%rbx,%rdx,4), %r9d
    movslq %r8d, %rdx
    movl (%rbx,%rdx,4), %r10d
    cmpl %r9d, %r10d
    jle .Lsort_i32sret
    movslq %r14d, %rdx
    movl (%rbx,%rdx,4), %ecx
    movl %r10d, (%rbx,%rdx,4)
    movslq %r8d, %rdx
    movl %ecx, (%rbx,%rdx,4)
    movl %r8d, %r14d
    jmp .Lsort_i32sift
.Lsort_i32sret:
    ret
    .section .note.GNU-stack,"",@progbits
    .section .note.GNU-stack,"",@progbits

