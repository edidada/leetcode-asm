# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3731. Find Missing Elements
    # int* findMissingElements(int* nums, int numsSize, int* returnSize)
    #
    .bss
    .balign 4
mk1:
    .zero 128 * 4
ob1:
    .zero 128 * 4
    .text
    .globl findMissingElements
findMissingElements:
    pushq %rbx
    pushq %rbp
    movq %rdi, %rbx
    movq %rdx, %rbp
    leaq mk1(%rip), %rdi
    movl $32, %ecx
    xorl %eax, %eax
    rep stosl
    movl $1000000, %r8d
    xorl %r9d, %r9d
    xorl %ecx, %ecx
.LfindMissingElementssc:
    cmpl %esi, %ecx
    jge .LfindMissingElementsscd
    movslq %ecx, %rax
    movl (%rbx,%rax,4), %eax
    leaq mk1(%rip), %r10
    movslq %eax, %r11
    movl $1, (%r10,%r11,4)
    cmpl %r8d, %eax
    jge .LfindMissingElementsno1
    movl %eax, %r8d
.LfindMissingElementsno1:
    cmpl %r9d, %eax
    jle .LfindMissingElementsno2
    movl %eax, %r9d
.LfindMissingElementsno2:
    incl %ecx
    jmp .LfindMissingElementssc
.LfindMissingElementsscd:
    leaq mk1(%rip), %r10
    leaq ob1(%rip), %r11
    xorl %ecx, %ecx
.LfindMissingElementsfl:
    cmpl %r9d, %r8d
    jg .LfindMissingElementsfld
    movslq %r8d, %rax
    cmpl $0, (%r10,%rax,4)
    jne .LfindMissingElementsnx
    movslq %ecx, %rax
    movl %r8d, (%r11,%rax,4)
    incl %ecx
.LfindMissingElementsnx:
    incl %r8d
    jmp .LfindMissingElementsfl
.LfindMissingElementsfld:
    movl %ecx, (%rbp)
    leaq ob1(%rip), %rax
    popq %rbp
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

