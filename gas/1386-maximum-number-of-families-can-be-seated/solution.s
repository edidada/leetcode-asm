# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 1386. Maximum Number of Families That Can Be Seated
    # int maxNumberOfFamilies(int n, int** reservedSeats, int reservedSeatsSize,
    #                         int* reservedSeatsColSize)
    #
    # 只有被预定的行需要单独处理。用哈希表把行号映射到 10 位座位掩码，
    # 其余行都能坐满 2 个家庭。
    .bss
    .balign 16
hk86:
    .zero 32768 * 4
hv86:
    .zero 32768 * 4
hu86:
    .zero 32768 * 4
    .text
    .globl maxNumberOfFamilies
maxNumberOfFamilies:
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    subq $40, %rsp
    movl %edi, (%rsp)  # n
    movq %rsi, %rbx  # reservedSeats
    movl %edx, %r12d  # size
    leaq hu86(%rip), %rdi
    movl $32768, %ecx
    xorl %eax, %eax
    rep stosl
    xorl %r13d, %r13d  # 不同行数量
    xorl %r14d, %r14d
.LmaxNumberOfFamiliesl:
    cmpl %r12d, %r14d
    jge .LmaxNumberOfFamiliesld
    movq (%rbx,%r14,8), %rax
    movl (%rax), %ecx  # row
    movl 4(%rax), %edx  # seat
    decl %edx  # 0..9
    movl %ecx, %eax
    movl $2654435761, %r8d
    imull %r8d, %eax
    shrl $17, %eax
    andl $32767, %eax
    leaq hu86(%rip), %rsi
    leaq hk86(%rip), %rdi
.LmaxNumberOfFamiliespb:
    cmpl $0, (%rsi,%rax,4)
    je .LmaxNumberOfFamiliesnew
    cmpl %ecx, (%rdi,%rax,4)
    je .LmaxNumberOfFamiliesfound
    incl %eax
    andl $32767, %eax
    jmp .LmaxNumberOfFamiliespb
.LmaxNumberOfFamiliesnew:
    movl $1, (%rsi,%rax,4)
    movl %ecx, (%rdi,%rax,4)
    leaq hv86(%rip), %r9
    movl $0, (%r9,%rax,4)
    incl %r13d
.LmaxNumberOfFamiliesfound:
    movl $1, %r8d
    movl %edx, %ecx
    shll %cl, %r8d
    leaq hv86(%rip), %rsi
    orl %r8d, (%rsi,%rax,4)
    incl %r14d
    jmp .LmaxNumberOfFamiliesl
.LmaxNumberOfFamiliesld:
    # 未被预定的行，每行 2 个家庭
    movl (%rsp), %eax
    subl %r13d, %eax
    addl %eax, %eax
    movl %eax, 8(%rsp)  # 答案
    xorl %r14d, %r14d
.LmaxNumberOfFamiliesag:
    cmpl $32768, %r14d
    jge .LmaxNumberOfFamiliesagd
    leaq hu86(%rip), %rsi
    cmpl $0, (%rsi,%r14,4)
    je .LmaxNumberOfFamiliesagn
    leaq hv86(%rip), %rsi
    movl (%rsi,%r14,4), %ecx
    testl $30, %ecx
    jnz .LmaxNumberOfFamiliesnl
    testl $480, %ecx
    jnz .LmaxNumberOfFamiliesone
    addl $2, 8(%rsp)
    jmp .LmaxNumberOfFamiliesagn
.LmaxNumberOfFamiliesnl:
    testl $120, %ecx
    jz .LmaxNumberOfFamiliesone
    testl $480, %ecx
    jnz .LmaxNumberOfFamiliesagn
.LmaxNumberOfFamiliesone:
    incl 8(%rsp)
.LmaxNumberOfFamiliesagn:
    incl %r14d
    jmp .LmaxNumberOfFamiliesag
.LmaxNumberOfFamiliesagd:
    movl 8(%rsp), %eax
    addq $40, %rsp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

