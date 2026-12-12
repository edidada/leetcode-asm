# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 2918. Minimum Equal Sum of Two Arrays After Replacing Zeros
    # long long minSum(int* nums1, int nums1Size, int* nums2, int nums2Size)
    #
    .text
    .globl minSum
minSum:
    pushq %rbx
    xorq %r8, %r8
    xorl %r9d, %r9d
    xorl %r10d, %r10d
.LminSuml1:
    cmpl %esi, %r10d
    jge .LminSuml1d
    movslq %r10d, %rax
    movl (%rdi,%rax,4), %eax
    testl %eax, %eax
    jz .LminSumz1
    cdqe 
    addq %rax, %r8
    jmp .LminSumn1
.LminSumz1:
    incl %r9d
.LminSumn1:
    incl %r10d
    jmp .LminSuml1
.LminSuml1d:
    xorq %r11, %r11
    xorl %ebx, %ebx
    xorl %r10d, %r10d
.LminSuml2:
    cmpl %ecx, %r10d
    jge .LminSuml2d
    movslq %r10d, %rax
    movl (%rdx,%rax,4), %eax
    testl %eax, %eax
    jz .LminSumz2
    cdqe 
    addq %rax, %r11
    jmp .LminSumn2
.LminSumz2:
    incl %ebx
.LminSumn2:
    incl %r10d
    jmp .LminSuml2
.LminSuml2d:
    movl %r9d, %eax
    addq %rax, %r8
    movl %ebx, %eax
    addq %rax, %r11
    testl %r9d, %r9d
    jnz .LminSumz1nz
    testl %ebx, %ebx
    jnz .LminSumonly2
    cmpq %r11, %r8
    jne .LminSumm1
    movq %r8, %rax
    jmp .LminSumret
.LminSumonly2:
    cmpq %r11, %r8
    jl .LminSumm1
    movq %r8, %rax
    jmp .LminSumret
.LminSumz1nz:
    testl %ebx, %ebx
    jz .LminSumonly1
    movq %r8, %rax
    cmpq %rax, %r11
    jle .LminSumret
    movq %r11, %rax
    jmp .LminSumret
.LminSumonly1:
    cmpq %r8, %r11
    jl .LminSumm1
    movq %r11, %rax
    jmp .LminSumret
.LminSumm1:
    movq $-1, %rax
.LminSumret:
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

