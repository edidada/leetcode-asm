# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 2904. Shortest and Lexicographically Smallest Beautiful String
    # char* shortestBeautifulSubstring(char* s, int k)
    #
    .bss
out9b:
    .zero 128 * 1
    .text
    .globl shortestBeautifulSubstring
shortestBeautifulSubstring:
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    movq %rdi, %rbx  # s
    movl %esi, %r12d  # k
    xorl %r13d, %r13d
.LshortestBeautifulSubstringlen:
    cmpb $0, (%rbx,%r13,1)
    je .LshortestBeautifulSubstringlend
    incl %r13d
    jmp .LshortestBeautifulSubstringlen
.LshortestBeautifulSubstringlend:
    xorl %r14d, %r14d  # best_len
    xorl %r15d, %r15d  # best_start
    xorl %r9d, %r9d  # i
.LshortestBeautifulSubstringol:
    cmpl %r13d, %r9d
    jge .LshortestBeautifulSubstringold
    xorl %r8d, %r8d  # 1 的个数
    movl %r9d, %r10d  # j
.LshortestBeautifulSubstringil:
    cmpl %r13d, %r10d
    jge .LshortestBeautifulSubstringnexti
    movslq %r10d, %rax
    cmpb $49, (%rbx,%rax,1)
    jne .LshortestBeautifulSubstringchk1
    incl %r8d
.LshortestBeautifulSubstringchk1:
    cmpl %r12d, %r8d
    jl .LshortestBeautifulSubstringinxt
    jg .LshortestBeautifulSubstringinxt
    movl %r10d, %eax
    subl %r9d, %eax
    incl %eax  # 候选长度
    testl %r14d, %r14d
    jz .LshortestBeautifulSubstringtake
    cmpl %r14d, %eax
    jl .LshortestBeautifulSubstringtake
    jg .LshortestBeautifulSubstringinxt
    movl %eax, %r11d
    xorl %ecx, %ecx
.LshortestBeautifulSubstringlx:
    cmpl %r11d, %ecx
    jge .LshortestBeautifulSubstringinxt
    leal (%r9d,%ecx,1), %edx
    movslq %edx, %rdx
    movzbl (%rbx,%rdx,1), %edi
    leal (%r15d,%ecx,1), %edx
    movslq %edx, %rdx
    movzbl (%rbx,%rdx,1), %esi
    cmpl %esi, %edi
    jl .LshortestBeautifulSubstringtake2
    jg .LshortestBeautifulSubstringinxt
    incl %ecx
    jmp .LshortestBeautifulSubstringlx
.LshortestBeautifulSubstringtake2:
    movl %r11d, %eax
.LshortestBeautifulSubstringtake:
    movl %eax, %r14d
    movl %r9d, %r15d
.LshortestBeautifulSubstringinxt:
    incl %r10d
    jmp .LshortestBeautifulSubstringil
.LshortestBeautifulSubstringnexti:
    incl %r9d
    jmp .LshortestBeautifulSubstringol
.LshortestBeautifulSubstringold:
    leaq out9b(%rip), %rdi
    testl %r14d, %r14d
    jz .LshortestBeautifulSubstringempty
    xorl %ecx, %ecx
.LshortestBeautifulSubstringcp:
    cmpl %r14d, %ecx
    jge .LshortestBeautifulSubstringcpd
    leal (%r15d,%ecx,1), %eax
    cdqe 
    movb (%rbx,%rax,1), %al
    movb %al, (%rdi,%rcx,1)
    incl %ecx
    jmp .LshortestBeautifulSubstringcp
.LshortestBeautifulSubstringcpd:
    movb $0, (%rdi,%rcx,1)
    movq %rdi, %rax
    jmp .LshortestBeautifulSubstringret
.LshortestBeautifulSubstringempty:
    movb $0, (%rdi)
    movq %rdi, %rax
.LshortestBeautifulSubstringret:
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

