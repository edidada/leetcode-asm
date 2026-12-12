# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3489. Zero Array Transformation IV
    # int minZeroArray(int* nums, int numsSize, int** queries, int queriesSize, int* queriesColSize)
    #
    .bss
    .balign 8
bs9:
    .zero 1800 * 8
    .text
    .globl minZeroArray
minZeroArray:
    pushq %rbx
    pushq %rbp
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    subq $96, %rsp
    movq %rdi, %r12
    movl %esi, %r13d
    movq %rdx, %r14
    movl %ecx, 8(%rsp)
    movq %r8, 16(%rsp)
    xorl %r15d, %r15d
    xorl %ecx, %ecx
.LminZeroArraymx:
    cmpl %r13d, %ecx
    jge .LminZeroArraymxd
    movslq %ecx, %rax
    movl (%r12,%rax,4), %eax
    cmpl %r15d, %eax
    jle .LminZeroArraymxn
    movl %eax, %r15d
.LminZeroArraymxn:
    incl %ecx
    jmp .LminZeroArraymx
.LminZeroArraymxd:
    movl %r15d, %eax
    shrl $6, %eax
    incl %eax
    movl %eax, 24(%rsp)
    leaq bs9(%rip), %rbx
    movl %r13d, %ecx
    imull %eax, %ecx
    shll $3, %ecx
    movq %rbx, %rdi
    xorl %eax, %eax
.LminZeroArrayzc:
    testl %ecx, %ecx
    jz .LminZeroArrayzcd
    movb $0, (%rdi)
    incq %rdi
    decl %ecx
    jmp .LminZeroArrayzc
.LminZeroArrayzcd:
    xorl %ecx, %ecx
    movl 24(%rsp), %eax
.LminZeroArraysetb:
    cmpl %r13d, %ecx
    jge .LminZeroArraysetbd
    movl %ecx, %edx
    imull %eax, %edx
    movslq %edx, %rdx
    movq $1, (%rbx,%rdx,8)
    incl %ecx
    jmp .LminZeroArraysetb
.LminZeroArraysetbd:
    movl $1, 40(%rsp)
    xorl %r8d, %r8d
.LminZeroArraychk0:
    cmpl %r13d, %r8d
    jge .LminZeroArraychk0d
    movslq %r8d, %rax
    movl (%r12,%rax,4), %eax
    testl %eax, %eax
    jnz .LminZeroArrayfailz
    incl %r8d
    jmp .LminZeroArraychk0
.LminZeroArrayfailz:
    movl $0, 40(%rsp)
.LminZeroArraychk0d:
    cmpl $0, 40(%rsp)
    je .LminZeroArraygo
    xorl %eax, %eax
    jmp .LminZeroArrayfin
.LminZeroArraygo:
    movl $1, 48(%rsp)
.LminZeroArraykl:
    movl 48(%rsp), %eax
    cmpl 8(%rsp), %eax
    jg .LminZeroArraykd
    decl %eax
    cdqe 
    movq (%r14,%rax,8), %rax
    movl (%rax), %ecx
    movl 4(%rax), %edx
    movl 8(%rax), %eax
    movl %ecx, 56(%rsp)
    movl %edx, 64(%rsp)
    movl %eax, 72(%rsp)
.LminZeroArrayil:
    movl 56(%rsp), %ecx
    cmpl 64(%rsp), %ecx
    jg .LminZeroArrayid
    movl %ecx, %eax
    imull 24(%rsp), %eax
    movl %eax, 80(%rsp)
    movl 24(%rsp), %r9d
    decl %r9d
.LminZeroArraysh:
    testl %r9d, %r9d
    js .LminZeroArrayshd
    movl 80(%rsp), %eax
    addl %r9d, %eax
    cdqe 
    movq (%rbx,%rax,8), %r10
    movq %r10, %r11
    movl 72(%rsp), %ecx
    shlq %cl, %r11
    testl %r9d, %r9d
    jz .LminZeroArraynose
    movl 80(%rsp), %eax
    addl %r9d, %eax
    decl %eax
    cdqe 
    movq (%rbx,%rax,8), %rax
    movl $64, %ecx
    subl 72(%rsp), %ecx
    shrq %cl, %rax
    orq %rax, %r11
.LminZeroArraynose:
    movl 80(%rsp), %eax
    addl %r9d, %eax
    cdqe 
    orq %r11, (%rbx,%rax,8)
    decl %r9d
    jmp .LminZeroArraysh
.LminZeroArrayshd:
    incl 56(%rsp)
    jmp .LminZeroArrayil
.LminZeroArrayid:
    xorl %r9d, %r9d
.LminZeroArrayck:
    cmpl %r13d, %r9d
    jge .LminZeroArrayckd
    movslq %r9d, %rax
    movl (%r12,%rax,4), %eax
    cmpl %r15d, %eax
    jg .LminZeroArrayckn
    movl %eax, %edx
    shrl $6, %eax
    andl $63, %edx
    movl %r9d, %ecx
    imull 24(%rsp), %ecx
    addl %eax, %ecx
    movslq %ecx, %rcx
    movq (%rbx,%rcx,8), %r10
    movl %edx, %ecx
    shrq %cl, %r10
    testb $1, %r10b
    jz .LminZeroArrayckn2
.LminZeroArrayckn:
    incl %r9d
    jmp .LminZeroArrayck
.LminZeroArrayckn2:
    jmp .LminZeroArraynextk
.LminZeroArrayckd:
    movl 48(%rsp), %eax
    jmp .LminZeroArrayfin
.LminZeroArraynextk:
    incl 48(%rsp)
    jmp .LminZeroArraykl
.LminZeroArraykd:
    movl $-1, %eax
.LminZeroArrayfin:
    addq $96, %rsp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbp
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

