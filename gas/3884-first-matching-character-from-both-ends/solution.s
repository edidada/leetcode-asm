# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3884. First Matching Character From Both Ends
    # int firstMatchingIndex(char *s)
    # 求长度 n，然后 i 从 0 开始比较 s[i] 与 s[n-1-i]，直到两端越过中点。
    #
    # System V AMD64 ABI: rdi = s
    .text
    .globl firstMatchingIndex
firstMatchingIndex:
    xorl %ecx, %ecx
.LfirstMatchingIndexlen:
    cmpb $0, (%rdi,%rcx,1)
    je .LfirstMatchingIndexscan
    incl %ecx
    jmp .LfirstMatchingIndexlen
.LfirstMatchingIndexscan:
    movl %ecx, %r8d
    decl %r8d  # 对称下标 j
    xorl %ecx, %ecx
.LfirstMatchingIndexeach:
    cmpl %r8d, %ecx
    jg .LfirstMatchingIndexnone
    movzbl (%rdi,%rcx,1), %eax
    movslq %r8d, %rdx
    movzbl (%rdi,%rdx,1), %edx
    cmpl %edx, %eax
    je .LfirstMatchingIndexout
    incl %ecx
    decl %r8d
    jmp .LfirstMatchingIndexeach
.LfirstMatchingIndexnone:
    movl $-1, %ecx
.LfirstMatchingIndexout:
    movl %ecx, %eax
    ret
    .section .note.GNU-stack,"",@progbits

