# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 946. Validate Stack Sequences
    # bool validateStackSequences(int* pushed, int pushedSize, int* popped, int poppedSize)
    #
    # 模拟：按 pushed 顺序入栈，只要栈顶等于 popped[j] 就不断出栈，最后检查 j 是否走完。
    .equ MAXS, 1024
    .bss
    .balign 4
stk:
    .zero 1024 * 4
    .text
    .globl validateStackSequences
validateStackSequences:
    pushq %rbx
    pushq %rbp
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    subq $8, %rsp
    movq %rdi, %rbx  # pushed
    movl %esi, %r12d
    movq %rdx, %r13  # popped
    movl %ecx, %r14d  # poppedSize
    leaq stk(%rip), %rbp
    xorl %r15d, %r15d  # 栈顶
    xorl %r8d, %r8d  # i
    xorl %r9d, %r9d  # j
.LvalidateStackSequencespush:
    cmpl %r12d, %r8d
    jge .LvalidateStackSequencesdone
    movslq %r8d, %rax
    movl (%rbx,%rax,4), %edx
    movslq %r15d, %rax
    movl %edx, (%rbp,%rax,4)
    incl %r15d
    incl %r8d
.LvalidateStackSequencespop:
    testl %r15d, %r15d
    jz .LvalidateStackSequencespush
    cmpl %r14d, %r9d
    jge .LvalidateStackSequencespush
    movl %r15d, %eax
    decl %eax
    movslq %eax, %rax
    movl (%rbp,%rax,4), %edx
    movslq %r9d, %rax
    cmpl (%r13,%rax,4), %edx
    jne .LvalidateStackSequencespush
    decl %r15d
    incl %r9d
    jmp .LvalidateStackSequencespop
.LvalidateStackSequencesdone:
    xorl %eax, %eax
    cmpl %r14d, %r9d
    jne .LvalidateStackSequencesret
    movl $1, %eax
.LvalidateStackSequencesret:
    addq $8, %rsp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbp
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

