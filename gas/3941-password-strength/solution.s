# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3941. Password Strength
    # int passwordStrength(char *password)
    # 26+26+10+4 个类别用位图去重，最后按 1/2/3/5 分累计。
    #
    # System V AMD64 ABI: rdi = password
    .bss
    .balign 8
pw_seen:
    .zero 66 * 1
    .text
    .globl passwordStrength
passwordStrength:
    leaq pw_seen(%rip), %r8
    xorl %ecx, %ecx
.LpasswordStrengthclear:
    cmpl $66, %ecx
    jge .LpasswordStrengthscan
    movb $0, (%r8,%rcx,1)
    incl %ecx
    jmp .LpasswordStrengthclear
.LpasswordStrengthscan:
    xorl %ecx, %ecx
.LpasswordStrengthwalk:
    movzbl (%rdi,%rcx,1), %eax
    testl %eax, %eax
    jz .LpasswordStrengthsum
    cmpl $97, %eax
    jl .LpasswordStrengthupper
    cmpl $122, %eax
    jg .LpasswordStrengthupper
    subl $97, %eax
    jmp .LpasswordStrengthmark
.LpasswordStrengthupper:
    cmpl $65, %eax
    jl .LpasswordStrengthdigit
    cmpl $90, %eax
    jg .LpasswordStrengthdigit
    subl $65, %eax
    addl $26, %eax
    jmp .LpasswordStrengthmark
.LpasswordStrengthdigit:
    cmpl $48, %eax
    jl .LpasswordStrengthspec
    cmpl $57, %eax
    jg .LpasswordStrengthspec
    subl $48, %eax
    addl $52, %eax
    jmp .LpasswordStrengthmark
.LpasswordStrengthspec:
    cmpl $33, %eax  # '!'
    je .LpasswordStrengths0
    cmpl $64, %eax  # '@'
    je .LpasswordStrengths1
    cmpl $35, %eax  # '#'
    je .LpasswordStrengths2
    cmpl $36, %eax  # '$'
    je .LpasswordStrengths3
    jmp .LpasswordStrengthcont
.LpasswordStrengths0:
    movl $62, %eax
    jmp .LpasswordStrengthmark
.LpasswordStrengths1:
    movl $63, %eax
    jmp .LpasswordStrengthmark
.LpasswordStrengths2:
    movl $64, %eax
    jmp .LpasswordStrengthmark
.LpasswordStrengths3:
    movl $65, %eax
.LpasswordStrengthmark:
    movslq %eax, %rdx
    movb $1, (%r8,%rdx,1)
.LpasswordStrengthcont:
    incl %ecx
    jmp .LpasswordStrengthwalk
.LpasswordStrengthsum:
    xorl %eax, %eax
    xorl %ecx, %ecx
.LpasswordStrengthlower:
    cmpl $26, %ecx
    jge .LpasswordStrengthupper2
    movslq %ecx, %rdx
    cmpb $0, (%r8,%rdx,1)
    je .LpasswordStrengthlnext
    incl %eax
.LpasswordStrengthlnext:
    incl %ecx
    jmp .LpasswordStrengthlower
.LpasswordStrengthupper2:
    xorl %ecx, %ecx
.LpasswordStrengthuloop:
    cmpl $26, %ecx
    jge .LpasswordStrengthdigits2
    leal 26(%rcx), %edx
    movslq %edx, %rdx
    cmpb $0, (%r8,%rdx,1)
    je .LpasswordStrengthunext
    addl $2, %eax
.LpasswordStrengthunext:
    incl %ecx
    jmp .LpasswordStrengthuloop
.LpasswordStrengthdigits2:
    xorl %ecx, %ecx
.LpasswordStrengthdloop:
    cmpl $10, %ecx
    jge .LpasswordStrengthspec2
    leal 52(%rcx), %edx
    movslq %edx, %rdx
    cmpb $0, (%r8,%rdx,1)
    je .LpasswordStrengthdnext
    addl $3, %eax
.LpasswordStrengthdnext:
    incl %ecx
    jmp .LpasswordStrengthdloop
.LpasswordStrengthspec2:
    xorl %ecx, %ecx
.LpasswordStrengthsloop:
    cmpl $4, %ecx
    jge .LpasswordStrengthdone
    leal 62(%rcx), %edx
    movslq %edx, %rdx
    cmpb $0, (%r8,%rdx,1)
    je .LpasswordStrengthsnext
    addl $5, %eax
.LpasswordStrengthsnext:
    incl %ecx
    jmp .LpasswordStrengthsloop
.LpasswordStrengthdone:
    ret
    .section .note.GNU-stack,"",@progbits

