# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3524. Find X Value of Array I
    # long long* resultArray(int* nums, int numsSize, int k, int* returnSize)
    #
    .bss
    .balign 8
ra_res:
    .zero 8 * 8
ra_cur:
    .zero 8 * 8
ra_nxt:
    .zero 8 * 8
    .text
    .globl resultArray
resultArray:
    pushq %rbx
    pushq %rbp
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    movq %rdi, %r12
    movl %esi, %r13d
    movl %edx, %r14d
    movq %rcx, %r15
    leaq ra_res(%rip), %rbx
    leaq ra_cur(%rip), %rbp
    xorl %ecx, %ecx
.LresultArrayzi:
    cmpl $8, %ecx
    jge .LresultArrayzid
    movq $0, (%rbx,%rcx,8)
    movq $0, (%rbp,%rcx,8)
    incl %ecx
    jmp .LresultArrayzi
.LresultArrayzid:
    xorl %r8d, %r8d
.LresultArrayxl:
    cmpl %r13d, %r8d
    jge .LresultArrayxd
    movslq %r8d, %rax
    movl (%r12,%rax,4), %eax
    xorl %edx, %edx
    divl %r14d
    movl %edx, %r9d
    leaq ra_nxt(%rip), %r10
    xorl %ecx, %ecx
.LresultArraynz:
    cmpl $8, %ecx
    jge .LresultArraynzd
    movq $0, (%r10,%rcx,8)
    incl %ecx
    jmp .LresultArraynz
.LresultArraynzd:
    movslq %r9d, %rax
    incq (%r10,%rax,8)
    xorl %ecx, %ecx
.LresultArrayrl:
    cmpl %r14d, %ecx
    jge .LresultArrayrd
    movslq %ecx, %rax
    movq (%rbp,%rax,8), %r11
    testq %r11, %r11
    jz .LresultArrayrn
    movl %ecx, %eax
    imull %r9d, %eax
    xorl %edx, %edx
    divl %r14d
    movslq %edx, %rax
    addq %r11, (%r10,%rax,8)
.LresultArrayrn:
    incl %ecx
    jmp .LresultArrayrl
.LresultArrayrd:
    xorl %ecx, %ecx
.LresultArrayacc:
    cmpl %r14d, %ecx
    jge .LresultArrayaccd
    movslq %ecx, %rax
    movq (%r10,%rax,8), %rdx
    addq %rdx, (%rbx,%rax,8)
    incl %ecx
    jmp .LresultArrayacc
.LresultArrayaccd:
    xorl %ecx, %ecx
.LresultArraycp:
    cmpl %r14d, %ecx
    jge .LresultArraycpd
    movslq %ecx, %rax
    movq (%r10,%rax,8), %rdx
    movq %rdx, (%rbp,%rax,8)
    incl %ecx
    jmp .LresultArraycp
.LresultArraycpd:
    incl %r8d
    jmp .LresultArrayxl
.LresultArrayxd:
    movl %r14d, (%r15)
    movq %rbx, %rax
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbp
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

