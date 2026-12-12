# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 2730. Find the Longest Semi-Repetitive Substring
    # int longestSemiRepetitiveSubstring(char* s)
    #
    # 滑动窗口，窗口内「相邻相等」的对数不超过 1。
    .text
    .globl longestSemiRepetitiveSubstring
longestSemiRepetitiveSubstring:
    pushq %rbx
    movq %rdi, %rbx
    xorl %ecx, %ecx
.LlongestSemiRepetitiveSubstringlen:
    cmpb $0, (%rbx,%rcx,1)
    je .LlongestSemiRepetitiveSubstringlend
    incl %ecx
    jmp .LlongestSemiRepetitiveSubstringlen
.LlongestSemiRepetitiveSubstringlend:
    movl %ecx, %r8d  # n
    xorl %eax, %eax  # best
    xorl %r9d, %r9d  # left
    xorl %r10d, %r10d  # right
    xorl %r11d, %r11d  # 窗口内相等对数
.LlongestSemiRepetitiveSubstringr:
    cmpl %r8d, %r10d
    jge .LlongestSemiRepetitiveSubstringrd
    cmpl %r9d, %r10d
    jle .LlongestSemiRepetitiveSubstringadd
    movl %r10d, %edx
    decl %edx
    movzbl (%rbx,%rdx,1), %esi
    movzbl (%rbx,%r10,1), %edi
    cmpl %edi, %esi
    jne .LlongestSemiRepetitiveSubstringadd
    incl %r11d
.LlongestSemiRepetitiveSubstringw:
    cmpl $1, %r11d
    jle .LlongestSemiRepetitiveSubstringadd
    movl %r9d, %edx
    incl %edx
    movzbl (%rbx,%r9,1), %esi
    movzbl (%rbx,%rdx,1), %edi
    cmpl %edi, %esi
    jne .LlongestSemiRepetitiveSubstringwl
    decl %r11d
.LlongestSemiRepetitiveSubstringwl:
    incl %r9d
    jmp .LlongestSemiRepetitiveSubstringw
.LlongestSemiRepetitiveSubstringadd:
    movl %r10d, %edx
    subl %r9d, %edx
    incl %edx
    cmpl %eax, %edx
    jle .LlongestSemiRepetitiveSubstringnx
    movl %edx, %eax
.LlongestSemiRepetitiveSubstringnx:
    incl %r10d
    jmp .LlongestSemiRepetitiveSubstringr
.LlongestSemiRepetitiveSubstringrd:
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

