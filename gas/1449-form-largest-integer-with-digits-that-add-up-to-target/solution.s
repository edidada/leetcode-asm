# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 1449. Form Largest Integer With Digits That Add up to Target
    # char* largestNumber(int* cost, int costSize, int target)
    #
    # 完全背包求"位数最多"，再按位贪心取最大数字。
    .bss
dp49:
    .zero 5005 * 4
buf49:
    .zero 5006 * 1
    .section .rodata
zero49:
    .ascii "0"
    .byte 0
    .text
    .text
    .globl largestNumber
largestNumber:
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    movq %rdi, %rbx  # cost
    movl %esi, %r12d  # costSize
    movl %edx, %r13d  # target
    leaq dp49(%rip), %r14
    xorl %ecx, %ecx
.LlargestNumberzi:
    cmpl %r13d, %ecx
    jg .LlargestNumberzid
    movslq %ecx, %rax
    movl $-1, (%r14,%rax,4)
    incl %ecx
    jmp .LlargestNumberzi
.LlargestNumberzid:
    movl $0, (%r14)
    movl $1, %r15d  # t
.LlargestNumbertl:
    cmpl %r13d, %r15d
    jg .LlargestNumbertld
    xorl %r8d, %r8d  # digit index
.LlargestNumberdl:
    cmpl %r12d, %r8d
    jge .LlargestNumberdn2
    movslq %r8d, %rax
    movl (%rbx,%rax,4), %edx  # c
    cmpl %edx, %r15d
    jl .LlargestNumberdnx
    movl %r15d, %eax
    subl %edx, %eax
    movslq %eax, %rax
    movl (%r14,%rax,4), %eax
    testl %eax, %eax
    js .LlargestNumberdnx
    incl %eax
    movslq %r15d, %rdx
    cmpl (%r14,%rdx,4), %eax
    jle .LlargestNumberdnx
    movl %eax, (%r14,%rdx,4)
.LlargestNumberdnx:
    incl %r8d
    jmp .LlargestNumberdl
.LlargestNumberdn2:
    incl %r15d
    jmp .LlargestNumbertl
.LlargestNumbertld:
    movslq %r13d, %rax
    movl (%r14,%rax,4), %r9d
    testl %r9d, %r9d
    js .LlargestNumberneg
    leaq buf49(%rip), %r10
    xorl %r11d, %r11d  # pos
    movl %r13d, %r15d  # 剩余
.LlargestNumberpl:
    cmpl %r9d, %r11d
    jge .LlargestNumberpld
    movl %r12d, %r8d
    decl %r8d
.LlargestNumberpk:
    testl %r8d, %r8d
    js .LlargestNumberpld
    movslq %r8d, %rax
    movl (%rbx,%rax,4), %edx
    cmpl %edx, %r15d
    jl .LlargestNumberpkn
    movl %r15d, %eax
    subl %edx, %eax
    movslq %eax, %rax
    movl (%r14,%rax,4), %eax
    movl %r15d, %edi
    movslq %edi, %rdi
    movl (%r14,%rdi,4), %edi
    decl %edi
    cmpl %edi, %eax
    jne .LlargestNumberpkn
    leal 49(%r8d), %eax
    movslq %r11d, %rdi
    movb %al, (%r10,%rdi,1)
    incl %r11d
    subl %edx, %r15d
    jmp .LlargestNumberpl
.LlargestNumberpkn:
    decl %r8d
    jmp .LlargestNumberpk
.LlargestNumberpld:
    movslq %r11d, %rax
    movb $0, (%r10,%rax,1)
    movq %r10, %rax
    jmp .LlargestNumberret
.LlargestNumberneg:
    leaq zero49(%rip), %rax
.LlargestNumberret:
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

