# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 1013. Partition Array Into Three Parts With Equal Sum
    # bool canThreePartsEqualSum(int* arr, int arrSize)
    #
    # 总和必须能被 3 整除；然后贪心切出三段和为 target 的连续区间。
    .text
    .globl canThreePartsEqualSum
canThreePartsEqualSum:
    xorl %eax, %eax
    xorl %ecx, %ecx
.LcanThreePartsEqualSums:
    cmpl %esi, %ecx
    jge .LcanThreePartsEqualSumsd
    movslq %ecx, %rdx
    addl (%rdi,%rdx,4), %eax
    incl %ecx
    jmp .LcanThreePartsEqualSums
.LcanThreePartsEqualSumsd:
    movl $3, %r8d
    cdq 
    idivl %r8d
    testl %edx, %edx
    jz .LcanThreePartsEqualSumok
    xorl %eax, %eax
    ret
.LcanThreePartsEqualSumok:
    movl %eax, %r8d
    xorl %r9d, %r9d
    xorl %r10d, %r10d
    xorl %ecx, %ecx
.LcanThreePartsEqualSuml:
    cmpl %esi, %ecx
    jge .LcanThreePartsEqualSumd
    movslq %ecx, %rdx
    addl (%rdi,%rdx,4), %r9d
    cmpl %r8d, %r9d
    jne .LcanThreePartsEqualSumn
    incl %r10d
    xorl %r9d, %r9d
.LcanThreePartsEqualSumn:
    incl %ecx
    jmp .LcanThreePartsEqualSuml
.LcanThreePartsEqualSumd:
    xorl %eax, %eax
    cmpl $3, %r10d
    setge %al
    ret
    .section .note.GNU-stack,"",@progbits

