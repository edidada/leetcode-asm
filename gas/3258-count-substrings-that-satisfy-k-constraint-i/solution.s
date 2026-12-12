# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3258. Count Substrings That Satisfy K-Constraint I
    # int countKConstraintSubstrings(char *s, int k)
    # 枚举所有子串，统计其中 0 的个数与 1 的个数，
    # 只要满足 zeros <= k 或 ones <= k 就计入答案。
    #
    # System V AMD64 ABI: rdi = s, esi = k, 返回值 eax
    .text
    .globl countKConstraintSubstrings
countKConstraintSubstrings:
    xorl %eax, %eax  # answer
    xorl %ecx, %ecx  # start index i
.LcountKConstraintSubstringsouter:
    movzbl (%rdi,%rcx,1), %edx
    testl %edx, %edx
    je .LcountKConstraintSubstringsdone
    xorl %r8d, %r8d  # zeros in s[i..j]
    xorl %r9d, %r9d  # ones in s[i..j]
    movl %ecx, %r10d  # end index j
.LcountKConstraintSubstringsinner:
    movzbl (%rdi,%r10,1), %edx
    testl %edx, %edx
    je .LcountKConstraintSubstringsnext_i
    cmpl $48, %edx
    jne .LcountKConstraintSubstringsone
    incl %r8d
    jmp .LcountKConstraintSubstringscheck
.LcountKConstraintSubstringsone:
    incl %r9d
.LcountKConstraintSubstringscheck:
    cmpl %esi, %r8d
    jle .LcountKConstraintSubstringsvalid  # zeros <= k
    cmpl %esi, %r9d
    jle .LcountKConstraintSubstringsvalid  # ones <= k
    jmp .LcountKConstraintSubstringsnext_i  # both exceed k, longer ones also fail
.LcountKConstraintSubstringsvalid:
    incl %eax
    incl %r10d
    jmp .LcountKConstraintSubstringsinner
.LcountKConstraintSubstringsnext_i:
    incl %ecx
    jmp .LcountKConstraintSubstringsouter
.LcountKConstraintSubstringsdone:
    ret
    .section .note.GNU-stack,"",@progbits

