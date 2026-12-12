# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 982. Triples with Bitwise AND Equal To Zero
    # int countTriplets(int* nums, int numsSize)
    #
    # 先统计所有有序点对 (i,j) 的按位与值出现次数，再对每个 k 累加与其与为 0 的点对次数。
    .bss
    .balign 8
pair:
    .zero 65536 * 4
    .text
    .globl countTriplets
countTriplets:
    pushq %rbx
    pushq %rbp
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    movq %rdi, %rbx
    movl %esi, %r12d
    leaq pair(%rip), %rdi
    xorl %eax, %eax
    movl $65536, %ecx
    rep stosl
    xorl %r13d, %r13d
.LcountTripletsoi:
    cmpl %r12d, %r13d
    jge .LcountTripletsoid
    movslq %r13d, %rax
    movl (%rbx,%rax,4), %r8d
    xorl %r14d, %r14d
.LcountTripletsoj:
    cmpl %r12d, %r14d
    jge .LcountTripletsojd
    movslq %r14d, %rax
    movl (%rbx,%rax,4), %eax
    andl %r8d, %eax
    movslq %eax, %rdx
    leaq pair(%rip), %rcx
    incl (%rcx,%rdx,4)
    incl %r14d
    jmp .LcountTripletsoj
.LcountTripletsojd:
    incl %r13d
    jmp .LcountTripletsoi
.LcountTripletsoid:
    xorl %r15d, %r15d
    xorl %r13d, %r13d
.LcountTripletsov:
    cmpl $65536, %r13d
    jge .LcountTripletsovd
    leaq pair(%rip), %rcx
    movslq %r13d, %rdx
    movl (%rcx,%rdx,4), %eax
    testl %eax, %eax
    je .LcountTripletsnextv
    xorl %r14d, %r14d
.LcountTripletsok:
    cmpl %r12d, %r14d
    jge .LcountTripletsokd
    movslq %r14d, %rdx
    movl (%rbx,%rdx,4), %ecx
    andl %r13d, %ecx
    jnz .LcountTripletsokn
    addl %eax, %r15d
.LcountTripletsokn:
    incl %r14d
    jmp .LcountTripletsok
.LcountTripletsokd:
.LcountTripletsnextv:
    incl %r13d
    jmp .LcountTripletsov
.LcountTripletsovd:
    movl %r15d, %eax
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbp
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

