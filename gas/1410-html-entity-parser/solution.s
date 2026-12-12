# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 1410. HTML Entity Parser
    # char* entityParser(char* text)
    #
    # 扫一遍字符串，遇到 '&' 尝试匹配 6 种实体，匹配上就输出对应字符。
    .bss
    .balign 16
ob10:
    .zero 100005 * 1
    .text
    .globl entityParser
entityParser:
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    subq $40, %rsp
    movq %rdi, %rbx
    leaq ob10(%rip), %r8
    xorl %r9d, %r9d
    xorl %r10d, %r10d
.LentityParserl:
    movslq %r9d, %rax
    movzbl (%rbx,%rax,1), %ecx
    testl %ecx, %ecx
    jz .LentityParserdone
    cmpl $38, %ecx
    jne .LentityParseremit
    # "&quot;"
    cmpl $1953461617, 1(%rbx,%rax,1)
    jne .LentityParsert2
    cmpb $59, 5(%rbx,%rax,1)
    jne .LentityParsert2
    movb $34, %cl
    addl $5, %r9d
    jmp .LentityParseremit
.LentityParsert2:
    # "&apos;"
    cmpl $1936683105, 1(%rbx,%rax,1)
    jne .LentityParsert3
    cmpb $59, 5(%rbx,%rax,1)
    jne .LentityParsert3
    movb $39, %cl
    addl $5, %r9d
    jmp .LentityParseremit
.LentityParsert3:
    # "&amp;"
    cmpl $997223777, 1(%rbx,%rax,1)
    jne .LentityParsert4
    movb $38, %cl
    addl $4, %r9d
    jmp .LentityParseremit
.LentityParsert4:
    # "&gt;"
    cmpb $103, 1(%rbx,%rax,1)
    jne .LentityParsert5
    cmpw $15220, 2(%rbx,%rax,1)
    jne .LentityParsert5
    movb $62, %cl
    addl $3, %r9d
    jmp .LentityParseremit
.LentityParsert5:
    # "&lt;"
    cmpb $108, 1(%rbx,%rax,1)
    jne .LentityParsert6
    cmpw $15220, 2(%rbx,%rax,1)
    jne .LentityParsert6
    movb $60, %cl
    addl $3, %r9d
    jmp .LentityParseremit
.LentityParsert6:
    # "&frasl;"
    cmpl $1935766118, 1(%rbx,%rax,1)
    jne .LentityParseramp
    cmpb $108, 5(%rbx,%rax,1)
    jne .LentityParseramp
    cmpb $59, 6(%rbx,%rax,1)
    jne .LentityParseramp
    movb $47, %cl
    addl $6, %r9d
    jmp .LentityParseremit
.LentityParseramp:
    movb $38, %cl
.LentityParseremit:
    movslq %r10d, %rax
    movb %cl, (%r8,%rax,1)
    incl %r10d
    incl %r9d
    jmp .LentityParserl
.LentityParserdone:
    movslq %r10d, %rax
    movb $0, (%r8,%rax,1)
    movq %r8, %rax
    addq $40, %rsp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

