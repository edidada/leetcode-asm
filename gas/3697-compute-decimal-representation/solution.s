# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3697. Compute Decimal Representation
    # int *decimalRepresentation(int n, int *returnSize)
    # 从低位到高位拆出非零数位，写入静态缓冲区后反转，得到降序结果。
    #
    # System V AMD64 ABI: edi = n, rsi = returnSize, 返回值 rax
    .bss
    .balign 4
decimal_representation_result:
    .zero 10 * 4
    .text
    .globl decimalRepresentation
decimalRepresentation:
    leaq decimal_representation_result(%rip), %r8
    xorl %ecx, %ecx  # result count
    testl %edi, %edi
    jg .LdecimalRepresentationsplit
    movl $0, (%r8)  # 防御性处理非正数
    movl $1, (%rsi)
    movq %r8, %rax
    ret
.LdecimalRepresentationsplit:
    movl %edi, %r9d  # remaining = n
    movl $1, %r10d  # place = 1
    movl $10, %r11d  # divisor
.LdecimalRepresentationdigit_loop:
    testl %r9d, %r9d
    jle .LdecimalRepresentationreverse
    movl %r9d, %eax
    xorl %edx, %edx
    divl %r11d  # eax = remaining / 10, edx = digit
    movl %eax, %r9d
    testl %edx, %edx
    jz .LdecimalRepresentationnext_digit
    imull %r10d, %edx  # digit * place
    movl %edx, (%r8,%rcx,4)
    incl %ecx
.LdecimalRepresentationnext_digit:
    imull $10, %r10d
    jmp .LdecimalRepresentationdigit_loop
.LdecimalRepresentationreverse:
    xorl %eax, %eax  # left
    leal -1(%rcx), %edx  # right
.LdecimalRepresentationreverse_loop:
    cmpl %edx, %eax
    jge .LdecimalRepresentationdone
    movl (%r8,%rax,4), %r9d
    movl (%r8,%rdx,4), %r10d
    movl %r10d, (%r8,%rax,4)
    movl %r9d, (%r8,%rdx,4)
    incl %eax
    decl %edx
    jmp .LdecimalRepresentationreverse_loop
.LdecimalRepresentationdone:
    movl %ecx, (%rsi)
    movq %r8, %rax
    ret
    .section .note.GNU-stack,"",@progbits

