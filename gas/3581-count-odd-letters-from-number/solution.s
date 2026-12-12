# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3581. Count Odd Letters from Number
    # int countOddLetters(int n)
    # 把每个数位换成英文单词后拼接，对字母做奇偶翻转，最后统计奇偶为奇的字母个数。
    #
    # System V AMD64 ABI
    .bss
    .balign 8
od_ptr:
    .zero 10 * 8
od_par:
    .zero 26 * 4
    .text
    .globl countOddLetters
countOddLetters:
    pushq %rbx
    pushq %r12
    leaq od_ptr(%rip), %r8
    leaq w_zero(%rip), %r9
    movq %r9, (%r8)
    leaq w_one(%rip), %r9
    movq %r9, 8(%r8)
    leaq w_two(%rip), %r9
    movq %r9, 16(%r8)
    leaq w_three(%rip), %r9
    movq %r9, 24(%r8)
    leaq w_four(%rip), %r9
    movq %r9, 32(%r8)
    leaq w_five(%rip), %r9
    movq %r9, 40(%r8)
    leaq w_six(%rip), %r9
    movq %r9, 48(%r8)
    leaq w_seven(%rip), %r9
    movq %r9, 56(%r8)
    leaq w_eight(%rip), %r9
    movq %r9, 64(%r8)
    leaq w_nine(%rip), %r9
    movq %r9, 72(%r8)
    leaq od_par(%rip), %r10
    xorl %ecx, %ecx
.LcountOddLetterszero:
    cmpl $26, %ecx
    jge .LcountOddLettersdigits
    movl $0, (%r10,%rcx,4)
    incl %ecx
    jmp .LcountOddLetterszero
.LcountOddLettersdigits:
    movl %edi, %eax
    movl $10, %ecx
.LcountOddLetterssplit:
    xorl %edx, %edx
    divl %ecx
    movl %eax, %r12d
    movl %edx, %r11d
    movq (%r8,%r11,8), %rbx
.LcountOddLettersletters:
    movzbl (%rbx), %eax
    testb %al, %al
    jz .LcountOddLettersnext_digit
    subl $97, %eax
    xorl $1, (%r10,%rax,4)
    incq %rbx
    jmp .LcountOddLettersletters
.LcountOddLettersnext_digit:
    testl %r12d, %r12d
    jz .LcountOddLetterscount
    movl %r12d, %eax
    jmp .LcountOddLetterssplit
.LcountOddLetterscount:
    xorl %eax, %eax
    xorl %ecx, %ecx
.LcountOddLetterssum:
    cmpl $26, %ecx
    jge .LcountOddLettersdone
    addl (%r10,%rcx,4), %eax
    incl %ecx
    jmp .LcountOddLetterssum
.LcountOddLettersdone:
    popq %r12
    popq %rbx
    ret
    .section .rodata
w_zero:
    .ascii "zero"
    .byte 0
w_one:
    .ascii "one"
    .byte 0
w_two:
    .ascii "two"
    .byte 0
w_three:
    .ascii "three"
    .byte 0
w_four:
    .ascii "four"
    .byte 0
w_five:
    .ascii "five"
    .byte 0
w_six:
    .ascii "six"
    .byte 0
w_seven:
    .ascii "seven"
    .byte 0
w_eight:
    .ascii "eight"
    .byte 0
w_nine:
    .ascii "nine"
    .byte 0
    .section .note.GNU-stack,"",@progbits

