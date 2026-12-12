# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 2937. Make Three Strings Equal
    # int findMinimumOperations(char* s1, char* s2, char* s3)
    #
    .text
    .globl findMinimumOperations
findMinimumOperations:
    xorl %r8d, %r8d
.LfindMinimumOperationscp:
    movslq %r8d, %r8
    movb (%rdi,%r8,1), %al
    testb %al, %al
    jz .LfindMinimumOperationscpd
    cmpb (%rsi,%r8,1), %al
    jne .LfindMinimumOperationscpd
    cmpb (%rdx,%r8,1), %al
    jne .LfindMinimumOperationscpd
    incl %r8d
    jmp .LfindMinimumOperationscp
.LfindMinimumOperationscpd:
    testl %r8d, %r8d
    jnz .LfindMinimumOperationsok
    movl $-1, %eax
    ret
.LfindMinimumOperationsok:
    xorl %eax, %eax
    xorl %ecx, %ecx
.LfindMinimumOperationsl1:
    movslq %ecx, %r9
    cmpb $0, (%rdi,%r9,1)
    je .LfindMinimumOperationsl1d
    incl %ecx
    jmp .LfindMinimumOperationsl1
.LfindMinimumOperationsl1d:
    addl %ecx, %eax
    xorl %ecx, %ecx
.LfindMinimumOperationsl2:
    movslq %ecx, %r9
    cmpb $0, (%rsi,%r9,1)
    je .LfindMinimumOperationsl2d
    incl %ecx
    jmp .LfindMinimumOperationsl2
.LfindMinimumOperationsl2d:
    addl %ecx, %eax
    xorl %ecx, %ecx
.LfindMinimumOperationsl3:
    movslq %ecx, %r9
    cmpb $0, (%rdx,%r9,1)
    je .LfindMinimumOperationsl3d
    incl %ecx
    jmp .LfindMinimumOperationsl3
.LfindMinimumOperationsl3d:
    addl %ecx, %eax
    movl %r8d, %ecx
    leal (%rcx,%rcx,2), %ecx
    subl %ecx, %eax
    ret
    .section .note.GNU-stack,"",@progbits

