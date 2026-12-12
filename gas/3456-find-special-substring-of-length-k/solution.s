# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3456. Find Special Substring of Length K
    # bool hasSpecialSubstring(char *s, int k)
    # 扫描每个极大相同字符连续段，若存在长度恰好为 k 的段则返回真。
    #
    # System V AMD64 ABI: rdi = s, esi = k, 返回值 al
    .text
    .globl hasSpecialSubstring
hasSpecialSubstring:
    movl %esi, %r8d  # k
    xorl %ecx, %ecx  # 当前扫描位置
.LhasSpecialSubstringrun_start:
    movzbl (%rdi,%rcx,1), %eax
    testl %eax, %eax
    je .LhasSpecialSubstringfalse
    movl %ecx, %r9d  # 段起点
.LhasSpecialSubstringcount:
    movzbl (%rdi,%rcx,1), %edx
    cmpl %eax, %edx
    jne .LhasSpecialSubstringrun_end
    incl %ecx
    jmp .LhasSpecialSubstringcount
.LhasSpecialSubstringrun_end:
    movl %ecx, %edx
    subl %r9d, %edx  # 段长度
    cmpl %r8d, %edx
    je .LhasSpecialSubstringtrue
    jmp .LhasSpecialSubstringrun_start
.LhasSpecialSubstringtrue:
    movl $1, %eax
    ret
.LhasSpecialSubstringfalse:
    xorl %eax, %eax
    ret
    .section .note.GNU-stack,"",@progbits

