# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3732. Maximum Product of Three Elements After One Replacement
    # long long maxProduct(int* nums, int numsSize)
    #
    .bss
    .balign 4
cp2:
    .zero 100005 * 4
pos2:
    .zero 8 * 4
    .text
    .globl maxProduct
maxProduct:
    pushq %rbx
    pushq %rbp
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    subq $32, %rsp
    movl %esi, %r12d
    leaq cp2(%rip), %rbx
    xorl %ecx, %ecx
.LmaxProductcp:
    cmpl %r12d, %ecx
    jge .LmaxProductcpd
    movslq %ecx, %rax
    movl (%rdi,%rax,4), %edx
    movl %edx, (%rbx,%rax,4)
    incl %ecx
    jmp .LmaxProductcp
.LmaxProductcpd:
    movq %rbx, %rdi
    movl %r12d, %esi
    call sort_i32
    leaq pos2(%rip), %r13
    cmpl $6, %r12d
    jge .LmaxProductsix
    xorl %ecx, %ecx
.LmaxProductall:
    cmpl %r12d, %ecx
    jge .LmaxProductalld
    movslq %ecx, %rax
    movl %ecx, (%r13,%rax,4)
    incl %ecx
    jmp .LmaxProductall
.LmaxProductalld:
    movl %r12d, %r14d
    jmp .LmaxProductposd
.LmaxProductsix:
    movl $0, (%r13)
    movl $1, 4(%r13)
    movl $2, 8(%r13)
    movl %r12d, %eax
    subl $3, %eax
    movl %eax, 12(%r13)
    incl %eax
    movl %eax, 16(%r13)
    incl %eax
    movl %eax, 20(%r13)
    movl $6, %r14d
.LmaxProductposd:
    movq $9223372036854775808, %r15
    xorl %r8d, %r8d
.LmaxProductt1:
    cmpl %r14d, %r8d
    jge .LmaxProductt1d
    leal 1(%r8d), %eax
    movl %eax, %r9d
.LmaxProductt2:
    cmpl %r14d, %r9d
    jge .LmaxProductt1n
    leal 1(%r9d), %eax
    movl %eax, %r10d
.LmaxProductt3:
    cmpl %r14d, %r10d
    jge .LmaxProductt2n
    movslq %r8d, %rax
    movslq (%r13,%rax,4), %rax
    movslq (%rbx,%rax,4), %rax
    movslq %r9d, %rcx
    movslq (%r13,%rcx,4), %rcx
    movslq (%rbx,%rcx,4), %rcx
    imulq %rcx, %rax
    movslq %r10d, %rcx
    movslq (%r13,%rcx,4), %rcx
    movslq (%rbx,%rcx,4), %rcx
    imulq %rcx, %rax
    cmpq %r15, %rax
    jle .LmaxProductt3n
    movq %rax, %r15
.LmaxProductt3n:
    incl %r10d
    jmp .LmaxProductt3
.LmaxProductt2n:
    incl %r9d
    jmp .LmaxProductt2
.LmaxProductt1n:
    incl %r8d
    jmp .LmaxProductt1
.LmaxProductt1d:
    movq $9223372036854775808, %r11
    movq $9223372036854775807, %rbp
    xorl %r8d, %r8d
.LmaxProductp1:
    cmpl %r14d, %r8d
    jge .LmaxProductp1d
    leal 1(%r8d), %eax
    movl %eax, %r9d
.LmaxProductp2:
    cmpl %r14d, %r9d
    jge .LmaxProductp1n
    movslq %r8d, %rax
    movslq (%r13,%rax,4), %rax
    movslq (%rbx,%rax,4), %rax
    movslq %r9d, %rcx
    movslq (%r13,%rcx,4), %rcx
    movslq (%rbx,%rcx,4), %rcx
    imulq %rcx, %rax
    cmpq %r11, %rax
    jle .LmaxProductpa
    movq %rax, %r11
.LmaxProductpa:
    cmpq %rbp, %rax
    jge .LmaxProductpb
    movq %rax, %rbp
.LmaxProductpb:
    incl %r9d
    jmp .LmaxProductp2
.LmaxProductp1n:
    incl %r8d
    jmp .LmaxProductp1
.LmaxProductp1d:
    movq %r11, %rax
    imulq $100000, %rax, %rax
    cmpq %r15, %rax
    jle .LmaxProductc2
    movq %rax, %r15
.LmaxProductc2:
    movq %rbp, %rax
    imulq $100000, %rax, %rax
    negq %rax
    cmpq %r15, %rax
    jle .LmaxProductfin
    movq %rax, %r15
.LmaxProductfin:
    movq %r15, %rax
    addq $32, %rsp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbp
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

