# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 1073. Adding Two Negabinary Numbers
    # int* addNegabinary(int* arr1, int arr1Size, int* arr2, int arr2Size, int* returnSize)
    #
    # 从低位往高位逐位相加，进位规则是 -2 进制：
    #   bit = sum & 1; carry = (bit - sum) / 2  （结果一定是偶数，右移即精确除 2）
    # 最高位可能继续产生进位，所以循环条件是 i>=0 || j>=0 || carry!=0。
    .bss
    .balign 4
nb_tmp:
    .zero 4096 * 4
    .text
    .globl addNegabinary
addNegabinary:
    pushq %rbx
    pushq %rbp
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    subq $8, %rsp
    movq %rdi, %rbx
    movl %esi, %r12d
    movq %rdx, %r13
    movl %ecx, %r14d
    movq %r8, %r15
    leaq nb_tmp(%rip), %rbp
    movl %r12d, %r9d
    decl %r9d
    movl %r14d, %r10d
    decl %r10d
    xorl %r11d, %r11d
    xorl %eax, %eax
.LaddNegabinaryloop:
    testl %r9d, %r9d
    js .LaddNegabinaryc1
    jmp .LaddNegabinarygo
.LaddNegabinaryc1:
    testl %r10d, %r10d
    js .LaddNegabinaryc2
    jmp .LaddNegabinarygo
.LaddNegabinaryc2:
    testl %eax, %eax
    jz .LaddNegabinarydone
.LaddNegabinarygo:
    testl %r9d, %r9d
    js .LaddNegabinarysk1
    movslq %r9d, %rcx
    addl (%rbx,%rcx,4), %eax
    decl %r9d
.LaddNegabinarysk1:
    testl %r10d, %r10d
    js .LaddNegabinarysk2
    movslq %r10d, %rcx
    addl (%r13,%rcx,4), %eax
    decl %r10d
.LaddNegabinarysk2:
    movl %eax, %ecx
    andl $1, %ecx
    movl %ecx, %edx
    subl %eax, %edx
    sarl $1, %edx
    movl %edx, %eax
    movl %ecx, (%rbp,%r11,4)
    incl %r11d
    jmp .LaddNegabinaryloop
.LaddNegabinarydone:
    cmpl $1, %r11d
    jle .LaddNegabinaryalloc
    movl %r11d, %ecx
    decl %ecx
    movslq %ecx, %rcx
    cmpl $0, (%rbp,%rcx,4)
    jne .LaddNegabinaryalloc
    decl %r11d
    jmp .LaddNegabinarydone
.LaddNegabinaryalloc:
    movl %r11d, (%rsp)
    movslq %r11d, %rdi
    shlq $2, %rdi
    call malloc@PLT
    movq %rax, %rbx
    movl (%rsp), %r11d
    xorl %ecx, %ecx
.LaddNegabinaryrev:
    cmpl %r11d, %ecx
    jge .LaddNegabinaryrevd
    movl %r11d, %eax
    decl %eax
    subl %ecx, %eax
    movslq %eax, %rdx
    movl (%rbp,%rdx,4), %edx
    movslq %ecx, %rax
    movl %edx, (%rbx,%rax,4)
    incl %ecx
    jmp .LaddNegabinaryrev
.LaddNegabinaryrevd:
    movl %r11d, (%r15)
    movq %rbx, %rax
    addq $8, %rsp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbp
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

