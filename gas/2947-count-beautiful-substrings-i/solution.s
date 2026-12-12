# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 2947. Count Beautiful Substrings I
    # int beautifulSubstrings(char* s, int k)
    #
    .text
    .globl beautifulSubstrings
beautifulSubstrings:
    pushq %rbx
    xorl %r10d, %r10d
.LbeautifulSubstringslen:
    movslq %r10d, %r11
    cmpb $0, (%rdi,%r11,1)
    je .LbeautifulSubstringslend
    incl %r10d
    jmp .LbeautifulSubstringslen
.LbeautifulSubstringslend:
    xorl %ebx, %ebx
    xorl %r8d, %r8d
.LbeautifulSubstringsol:
    cmpl %r10d, %r8d
    jge .LbeautifulSubstringsold
    xorl %r9d, %r9d
    movl %r8d, %r11d
.LbeautifulSubstringsil:
    cmpl %r10d, %r11d
    jge .LbeautifulSubstringsild
    movslq %r11d, %rcx
    movzbl (%rdi,%rcx,1), %ecx
    cmpb $97, %cl
    je .LbeautifulSubstringsvow
    cmpb $101, %cl
    je .LbeautifulSubstringsvow
    cmpb $105, %cl
    je .LbeautifulSubstringsvow
    cmpb $111, %cl
    je .LbeautifulSubstringsvow
    cmpb $117, %cl
    je .LbeautifulSubstringsvow
    jmp .LbeautifulSubstringschk
.LbeautifulSubstringsvow:
    incl %r9d
.LbeautifulSubstringschk:
    movl %r11d, %ecx
    subl %r8d, %ecx
    incl %ecx
    subl %r9d, %ecx
    cmpl %r9d, %ecx
    jne .LbeautifulSubstringsnx
    movl %r9d, %eax
    imull %ecx, %eax
    xorl %edx, %edx
    divl %esi
    testl %edx, %edx
    jnz .LbeautifulSubstringsnx
    incl %ebx
.LbeautifulSubstringsnx:
    incl %r11d
    jmp .LbeautifulSubstringsil
.LbeautifulSubstringsild:
    incl %r8d
    jmp .LbeautifulSubstringsol
.LbeautifulSubstringsold:
    movl %ebx, %eax
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

