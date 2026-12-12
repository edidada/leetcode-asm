# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 2910. Minimum Number of Groups to Create a Valid Assignment
    # int minGroupsForValidAssignment(int* balls, int ballsSize)
    #
    .bss
    .balign 4
cop9c:
    .zero 100005 * 4
cnt9d:
    .zero 100005 * 4
    .text
    .globl minGroupsForValidAssignment
minGroupsForValidAssignment:
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    movq %rdi, %rbx
    movl %esi, %r12d
    leaq cop9c(%rip), %rdi
    xorl %ecx, %ecx
.LminGroupsForValidAssignmentcp:
    cmpl %r12d, %ecx
    jge .LminGroupsForValidAssignmentcpd
    movslq %ecx, %rax
    movl (%rbx,%rax,4), %edx
    movl %edx, (%rdi,%rax,4)
    incl %ecx
    jmp .LminGroupsForValidAssignmentcp
.LminGroupsForValidAssignmentcpd:
    movl %r12d, %esi
    call sort_i32
    leaq cnt9d(%rip), %r8
    xorl %ecx, %ecx
.LminGroupsForValidAssignmentz:
    cmpl %r12d, %ecx
    jg .LminGroupsForValidAssignmentzd
    movl $0, (%r8,%rcx,4)
    incl %ecx
    jmp .LminGroupsForValidAssignmentz
.LminGroupsForValidAssignmentzd:
    leaq cop9c(%rip), %r9
    movl $1, %r13d
    movl $2147483647, %r14d
    movl $1, %ecx
.LminGroupsForValidAssignmentrl:
    cmpl %r12d, %ecx
    jge .LminGroupsForValidAssignmentrld
    movslq %ecx, %rax
    movl (%r9,%rax,4), %edx
    cmpl -4(%r9,%rax,4), %edx
    jne .LminGroupsForValidAssignmentdiff
    incl %r13d
    jmp .LminGroupsForValidAssignmentrn
.LminGroupsForValidAssignmentdiff:
    incl (%r8,%r13,4)
    cmpl %r14d, %r13d
    jge .LminGroupsForValidAssignmentr1
    movl %r13d, %r14d
.LminGroupsForValidAssignmentr1:
    movl $1, %r13d
.LminGroupsForValidAssignmentrn:
    incl %ecx
    jmp .LminGroupsForValidAssignmentrl
.LminGroupsForValidAssignmentrld:
    incl (%r8,%r13,4)
    cmpl %r14d, %r13d
    jge .LminGroupsForValidAssignmentr2
    movl %r13d, %r14d
.LminGroupsForValidAssignmentr2:
    movl %r14d, %r15d
.LminGroupsForValidAssignmentgl:
    testl %r15d, %r15d
    jle .LminGroupsForValidAssignmentfail
    xorl %r11d, %r11d
    xorl %r10d, %r10d
.LminGroupsForValidAssignmentfl:
    cmpl %r12d, %r10d
    jg .LminGroupsForValidAssignmentfld
    movslq %r10d, %rax
    movl (%r8,%rax,4), %ebx
    testl %ebx, %ebx
    jz .LminGroupsForValidAssignmentfnx
    leal (%r10d,%r15d,1), %eax
    xorl %edx, %edx
    leal 1(%r15d), %ecx
    divl %ecx
    movl %eax, %edx
    imull %r15d, %edx
    cmpl %r10d, %edx
    jg .LminGroupsForValidAssignmentnext_g
    imull %ebx, %eax
    addl %eax, %r11d
.LminGroupsForValidAssignmentfnx:
    incl %r10d
    jmp .LminGroupsForValidAssignmentfl
.LminGroupsForValidAssignmentfld:
    movl %r11d, %eax
    jmp .LminGroupsForValidAssignmentret
.LminGroupsForValidAssignmentnext_g:
    decl %r15d
    jmp .LminGroupsForValidAssignmentgl
.LminGroupsForValidAssignmentfail:
    xorl %eax, %eax
.LminGroupsForValidAssignmentret:
    popq %r15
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

