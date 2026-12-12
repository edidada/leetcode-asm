# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3461. Check if Digits Are Equal in String After Operations I
    # bool hasSameDigits(char *s)
    # 反复把相邻数字替换为 (a + b) % 10，直到只剩两位，判断它们是否相等。
    #
    # System V AMD64 ABI: rdi = s, 返回值 al
    .bss
digit_work:
    .zero 128 * 1
    .text
    .globl hasSameDigits
hasSameDigits:
    leaq digit_work(%rip), %r8
    xorl %ecx, %ecx
.LhasSameDigitscopy:
    movb (%rdi,%rcx,1), %al
    movb %al, (%r8,%rcx,1)
    testb %al, %al
    je .LhasSameDigitscopied
    incl %ecx
    jmp .LhasSameDigitscopy
.LhasSameDigitscopied:
    # ecx = 当前串长度
.LhasSameDigitscompress:
    cmpl $2, %ecx
    jle .LhasSameDigitscheck
    xorl %edx, %edx  # 写入位置
.LhasSameDigitscompress_loop:
    leal 1(%rdx), %eax
    cmpl %ecx, %eax
    jge .LhasSameDigitscompressed
    movzbl (%r8,%rdx,1), %eax
    subl $48, %eax
    movzbl 1(%r8,%rdx,1), %r9d
    subl $48, %r9d
    addl %r9d, %eax
    cmpl $10, %eax
    jl .LhasSameDigitsstore
    subl $10, %eax  # (a + b) % 10
.LhasSameDigitsstore:
    addl $48, %eax
    movb %al, (%r8,%rdx,1)
    incl %edx
    jmp .LhasSameDigitscompress_loop
.LhasSameDigitscompressed:
    decl %ecx
    jmp .LhasSameDigitscompress
.LhasSameDigitscheck:
    movzbl (%r8), %eax
    movzbl 1(%r8), %edx
    cmpl %edx, %eax
    sete %al
    movzbl %al, %eax
    ret
    .section .note.GNU-stack,"",@progbits

