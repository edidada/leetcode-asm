# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3483. Unique 3-Digit Even Numbers
    # int totalNumbers(int *digits, int digitsSize)
    # 枚举所有下标三元组，构造合法三位偶数，用 seen 数组去重后计数。
    #
    # System V AMD64 ABI: rdi = digits, esi = digitsSize
    .bss
    .balign 1
seen_3digit:
    .zero 1000 * 1
    .text
    .globl totalNumbers
totalNumbers:
    pushq %rbx
    movl %esi, %ebx  # size
    leaq seen_3digit(%rip), %rdx
    xorl %eax, %eax
.LtotalNumberszero_seen:
    cmpl $1000, %eax
    jge .LtotalNumberszero_done
    movb $0, (%rdx,%rax,1)
    incl %eax
    jmp .LtotalNumberszero_seen
.LtotalNumberszero_done:
    xorl %r11d, %r11d  # count = 0
    xorl %r8d, %r8d  # i = hundreds index
.LtotalNumbersi_loop:
    cmpl %ebx, %r8d
    jge .LtotalNumbersdone
    movl (%rdi,%r8,4), %eax
    testl %eax, %eax
    jz .LtotalNumbersnext_i  # hundreds digit must be nonzero
    xorl %r9d, %r9d  # j = tens index
.LtotalNumbersj_loop:
    cmpl %ebx, %r9d
    jge .LtotalNumbersnext_i
    cmpl %r8d, %r9d
    je .LtotalNumbersnext_j
    xorl %r10d, %r10d  # k = ones index
.LtotalNumbersk_loop:
    cmpl %ebx, %r10d
    jge .LtotalNumbersnext_j
    cmpl %r8d, %r10d
    je .LtotalNumbersnext_k
    cmpl %r9d, %r10d
    je .LtotalNumbersnext_k
    movl (%rdi,%r10,4), %ecx
    testl $1, %ecx
    jnz .LtotalNumbersnext_k  # last digit must be even
    imull $100, (%rdi,%r8,4), %eax
    movl (%rdi,%r9,4), %esi
    imull $10, %esi, %esi
    addl %esi, %eax
    addl %ecx, %eax
    cmpb $0, (%rdx,%rax,1)
    jne .LtotalNumbersnext_k
    movb $1, (%rdx,%rax,1)
    incl %r11d
.LtotalNumbersnext_k:
    incl %r10d
    jmp .LtotalNumbersk_loop
.LtotalNumbersnext_j:
    incl %r9d
    jmp .LtotalNumbersj_loop
.LtotalNumbersnext_i:
    incl %r8d
    jmp .LtotalNumbersi_loop
.LtotalNumbersdone:
    movl %r11d, %eax
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

