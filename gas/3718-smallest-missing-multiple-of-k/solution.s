# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3718. Smallest Missing Multiple of K
    # int missingMultiple(int* nums, int numsSize, int k)
    #
    .bss
    .balign 4
mk8:
    .zero 100005 * 4
    .text
    .globl missingMultiple
missingMultiple:
    pushq %rbx
    movq %rdi, %rbx
    leaq mk8(%rip), %rdi
    movl $100005, %ecx
    xorl %eax, %eax
    rep stosl
    leaq mk8(%rip), %rdi
    xorl %ecx, %ecx
.LmissingMultiplemk:
    cmpl %esi, %ecx
    jge .LmissingMultiplemkd
    movslq %ecx, %rax
    movl (%rbx,%rax,4), %eax
    movslq %eax, %rax
    movl $1, (%rdi,%rax,4)
    incl %ecx
    jmp .LmissingMultiplemk
.LmissingMultiplemkd:
    movl %edx, %ecx
.LmissingMultiplefind:
    movslq %ecx, %rax
    cmpl $0, (%rdi,%rax,4)
    je .LmissingMultiplefin
    addl %edx, %ecx
    jmp .LmissingMultiplefind
.LmissingMultiplefin:
    movl %ecx, %eax
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

