# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 921. Minimum Add to Make Parentheses Valid
    # int minAddToMakeValid(char *s)
    # 统计未匹配的右括号与最后剩余的左括号数，两者之和即需要补的括号数。
    #
    # System V AMD64 ABI: rdi = s
    .text
    .globl minAddToMakeValid
minAddToMakeValid:
    xorl %r8d, %r8d  # 待补右括号
    xorl %r9d, %r9d  # 当前深度
    xorl %ecx, %ecx
.LminAddToMakeValidloop:
    movzbl (%rdi,%rcx,1), %eax
    testl %eax, %eax
    jz .LminAddToMakeValiddone
    cmpl $40, %eax  # '('
    jne .LminAddToMakeValidclose
    incl %r9d
    jmp .LminAddToMakeValidnext
.LminAddToMakeValidclose:
    testl %r9d, %r9d
    jz .LminAddToMakeValidneed
    decl %r9d
    jmp .LminAddToMakeValidnext
.LminAddToMakeValidneed:
    incl %r8d
.LminAddToMakeValidnext:
    incl %ecx
    jmp .LminAddToMakeValidloop
.LminAddToMakeValiddone:
    movl %r8d, %eax
    addl %r9d, %eax
    ret
    .section .note.GNU-stack,"",@progbits

