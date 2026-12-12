# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 1616. Split Two Strings to Make Palindrome
    # bool checkPalindromeFormation(char* a, char* b)
    .text
    # rdi/ rsi 两个字符串，返回 eax=1 表示可形成回文
    # 先按 s1 前段 + s2 后段匹配，再检查剩下的中段是否为回文（s1 或 s2 任一是即可）
try16:
    pushq %rbx
    movq %rdi, %rbx
    xorl %ecx, %ecx  # 长度
.Ltry16len:
    movslq %ecx, %rax
    cmpb $0, (%rbx,%rax,1)
    je .Ltry16lend
    incl %ecx
    jmp .Ltry16len
.Ltry16lend:
    movl %ecx, %r8d
    decl %r8d  # j
    xorl %r9d, %r9d  # i
.Ltry16cmp:
    cmpl %r8d, %r9d
    jge .Ltry16mid
    movslq %r9d, %rax
    movzbl (%rbx,%rax,1), %edx
    movslq %r8d, %rax
    movzbl (%rsi,%rax,1), %r10d
    cmpl %r10d, %edx
    jne .Ltry16mid
    incl %r9d
    decl %r8d
    jmp .Ltry16cmp
.Ltry16mid:
    # 检查 s1[i..j] 是否回文
    movl %r9d, %r10d
    movl %r8d, %r11d
.Ltry16c1:
    cmpl %r11d, %r10d
    jge .Ltry16yes
    movslq %r10d, %rax
    movzbl (%rbx,%rax,1), %edx
    movslq %r11d, %rax
    cmpb (%rbx,%rax,1), %dl
    jne .Ltry16try2
    incl %r10d
    decl %r11d
    jmp .Ltry16c1
.Ltry16try2:
    # 检查 s2[i..j] 是否回文
    movl %r9d, %r10d
    movl %r8d, %r11d
.Ltry16c2:
    cmpl %r11d, %r10d
    jge .Ltry16yes
    movslq %r10d, %rax
    movzbl (%rsi,%rax,1), %edx
    movslq %r11d, %rax
    cmpb (%rsi,%rax,1), %dl
    jne .Ltry16no
    incl %r10d
    decl %r11d
    jmp .Ltry16c2
.Ltry16yes:
    movl $1, %eax
    popq %rbx
    ret
.Ltry16no:
    xorl %eax, %eax
    popq %rbx
    ret
    .globl checkPalindromeFormation
checkPalindromeFormation:
    pushq %rbx
    pushq %r12
    movq %rdi, %rbx
    movq %rsi, %r12
    call try16
    testl %eax, %eax
    jnz .LcheckPalindromeFormationy
    movq %r12, %rdi
    movq %rbx, %rsi
    call try16
    jmp .LcheckPalindromeFormationr
.LcheckPalindromeFormationy:
    movl $1, %eax
.LcheckPalindromeFormationr:
    popq %r12
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

