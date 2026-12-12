# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 949. Largest Time for Given Digits
    # char* largestTimeFromDigits(int* arr, int arrSize)
    #
    # 枚举 4 个数字的所有排列，取合法（HH < 24、MM < 60）的最大时刻。
    .bss
    .balign 4
bd:
    .zero 4 * 4
best:
    .zero 1 * 4
out:
    .zero 8 * 1
    .text
    .globl largestTimeFromDigits
largestTimeFromDigits:
    pushq %rbx
    pushq %rbp
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    subq $8, %rsp
    movq %rdi, %rbx
    movl %esi, %r12d
    leaq best(%rip), %r13
    movl $-1, (%r13)
    leaq bd(%rip), %r14
    xorl %ecx, %ecx  # i
.LlargestTimeFromDigitsl1:
    cmpl %r12d, %ecx
    jge .LlargestTimeFromDigitsd1
    xorl %edx, %edx  # j
.LlargestTimeFromDigitsl2:
    cmpl %r12d, %edx
    jge .LlargestTimeFromDigitsd2
    cmpl %ecx, %edx
    je .LlargestTimeFromDigitse2
    xorl %r8d, %r8d  # k
.LlargestTimeFromDigitsl3:
    cmpl %r12d, %r8d
    jge .LlargestTimeFromDigitsd3
    cmpl %ecx, %r8d
    je .LlargestTimeFromDigitse3
    cmpl %edx, %r8d
    je .LlargestTimeFromDigitse3
    xorl %r9d, %r9d  # l
.LlargestTimeFromDigitsl4:
    cmpl %r12d, %r9d
    jge .LlargestTimeFromDigitsd4
    cmpl %ecx, %r9d
    je .LlargestTimeFromDigitse4
    cmpl %edx, %r9d
    je .LlargestTimeFromDigitse4
    cmpl %r8d, %r9d
    je .LlargestTimeFromDigitse4
    movslq %ecx, %rax
    movl (%rbx,%rax,4), %eax
    imull $10, %eax, %eax
    movslq %edx, %r10
    addl (%rbx,%r10,4), %eax  # hh
    cmpl $24, %eax
    jge .LlargestTimeFromDigitse4
    movslq %r8d, %r10
    movl (%rbx,%r10,4), %r11d
    imull $10, %r11d, %r11d
    movslq %r9d, %r10
    addl (%rbx,%r10,4), %r11d  # mm
    cmpl $60, %r11d
    jge .LlargestTimeFromDigitse4
    movl %eax, %r10d
    imull $60, %r10d, %r10d
    addl %r11d, %r10d
    cmpl (%r13), %r10d
    jle .LlargestTimeFromDigitse4
    movl %r10d, (%r13)
    movslq %ecx, %rax
    movl (%rbx,%rax,4), %eax
    movl %eax, (%r14)
    movslq %edx, %r10
    movl (%rbx,%r10,4), %r10d
    movl %r10d, 4(%r14)
    movslq %r8d, %r10
    movl (%rbx,%r10,4), %r10d
    movl %r10d, 8(%r14)
    movslq %r9d, %r10
    movl (%rbx,%r10,4), %r10d
    movl %r10d, 12(%r14)
.LlargestTimeFromDigitse4:
    incl %r9d
    jmp .LlargestTimeFromDigitsl4
.LlargestTimeFromDigitsd4:
    incl %r8d
    jmp .LlargestTimeFromDigitsl3
.LlargestTimeFromDigitse3:
    incl %r8d
    jmp .LlargestTimeFromDigitsl3
.LlargestTimeFromDigitsd3:
    incl %edx
    jmp .LlargestTimeFromDigitsl2
.LlargestTimeFromDigitse2:
    incl %edx
    jmp .LlargestTimeFromDigitsl2
.LlargestTimeFromDigitsd2:
    incl %ecx
    jmp .LlargestTimeFromDigitsl1
.LlargestTimeFromDigitsd1:
    leaq out(%rip), %rdi
    cmpl $0, (%r13)
    jge .LlargestTimeFromDigitsfmt
    movb $0, (%rdi)
    movq %rdi, %rax
    jmp .LlargestTimeFromDigitsret
.LlargestTimeFromDigitsfmt:
    movl (%r14), %eax
    addb $48, %al
    movb %al, (%rdi)
    movl 4(%r14), %eax
    addb $48, %al
    movb %al, 1(%rdi)
    movb $58, 2(%rdi)
    movl 8(%r14), %eax
    addb $48, %al
    movb %al, 3(%rdi)
    movl 12(%r14), %eax
    addb $48, %al
    movb %al, 4(%rdi)
    movb $0, 5(%rdi)
    movq %rdi, %rax
.LlargestTimeFromDigitsret:
    addq $8, %rsp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbp
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

