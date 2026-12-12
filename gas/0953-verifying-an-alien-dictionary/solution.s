# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 953. Verifying an Alien Dictionary
    # bool isAlienSorted(char** words, int wordsSize, char* order)
    #
    # 按 order 建立字符排名表，然后逐对比较相邻单词。
    .bss
    .balign 1
rank:
    .zero 256 * 1
    .text
    .globl isAlienSorted
isAlienSorted:
    pushq %rbx
    pushq %rbp
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    subq $8, %rsp
    movq %rdi, %rbx  # words
    movl %esi, %r12d  # n
    leaq rank(%rip), %r13
    # 建排名表
    xorl %ecx, %ecx
.LisAlienSortedfill:
    movzbl (%rdx,%rcx,1), %eax
    testb %al, %al
    jz .LisAlienSortedfilld
    movb %cl, (%r13,%rax,1)
    incl %ecx
    jmp .LisAlienSortedfill
.LisAlienSortedfilld:
    movl $1, %ebp  # i
.LisAlienSortedpair:
    cmpl %r12d, %ebp
    jge .LisAlienSortedok
    movl %ebp, %eax
    decl %eax
    movslq %eax, %rax
    movq (%rbx,%rax,8), %rdi  # a
    movslq %ebp, %rax
    movq (%rbx,%rax,8), %rsi  # b
    xorl %ecx, %ecx
.LisAlienSortedch:
    movzbl (%rdi,%rcx,1), %eax
    movzbl (%rsi,%rcx,1), %r8d
    testb %al, %al
    jz .LisAlienSortedaend
    testb %r8b, %r8b
    jz .LisAlienSortedbad
    cmpb %r8b, %al
    je .LisAlienSortedsame
    movslq %eax, %rax
    movzbl (%r13,%rax,1), %r9d
    movslq %r8d, %rax
    movzbl (%r13,%rax,1), %r10d
    cmpl %r10d, %r9d
    jl .LisAlienSortednextpair
    jmp .LisAlienSortedbad
.LisAlienSortedsame:
    incl %ecx
    jmp .LisAlienSortedch
.LisAlienSortedaend:
    jmp .LisAlienSortednextpair
.LisAlienSortedbad:
    xorl %eax, %eax
    jmp .LisAlienSortedret
.LisAlienSortednextpair:
    incl %ebp
    jmp .LisAlienSortedpair
.LisAlienSortedok:
    movl $1, %eax
.LisAlienSortedret:
    addq $8, %rsp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbp
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

