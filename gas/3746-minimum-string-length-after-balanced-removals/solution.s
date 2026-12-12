# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3746. Minimum String Length After Balanced Removals
    # int minLengthAfterRemovals(char* s)
    #
    .text
    .globl minLengthAfterRemovals
minLengthAfterRemovals:
    xorl %ecx, %ecx
    xorl %edx, %edx
.LminLengthAfterRemovalsl:
    movzbl (%rdi), %eax
    testb %al, %al
    jz .LminLengthAfterRemovalsd
    cmpb $97, %al
    jne .LminLengthAfterRemovalsb
    incl %ecx
    jmp .LminLengthAfterRemovalsn
.LminLengthAfterRemovalsb:
    incl %edx
.LminLengthAfterRemovalsn:
    incq %rdi
    jmp .LminLengthAfterRemovalsl
.LminLengthAfterRemovalsd:
    movl %ecx, %eax
    subl %edx, %eax
    testl %eax, %eax
    jge .LminLengthAfterRemovalsfin
    negl %eax
.LminLengthAfterRemovalsfin:
    ret
    .section .note.GNU-stack,"",@progbits

