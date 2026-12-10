# LeetCode 415. Add Strings
# char *addStrings(char *num1, char *num2)
# GAS (AT&T syntax) / System V AMD64 ABI
# rdi = num1, rsi = num2, 返回值 rax
# 从末尾逐位相加到静态缓冲区，最后反转

    .text
    .globl  addStrings
    .type   addStrings, @function
addStrings:
    pushq   %rbx
    pushq   %r12
    pushq   %r13
    pushq   %r14
    leaq    add_strings_buffer(%rip), %r9
    xorl    %r10d, %r10d
.Las_len1:
    cmpb    $0, (%rdi,%r10)
    je      .Las_len2_start
    incl    %r10d
    jmp     .Las_len1
.Las_len2_start:
    xorl    %r11d, %r11d
.Las_len2:
    cmpb    $0, (%rsi,%r11)
    je      .Las_init
    incl    %r11d
    jmp     .Las_len2
.Las_init:
    leal    -1(%r10), %r13d         # i
    leal    -1(%r11), %r14d         # j
    xorl    %ecx, %ecx              # 输出下标
    xorl    %r8d, %r8d              # 进位
.Las_loop:
    testl   %r13d, %r13d
    js      .Las_no1
    movzbl  (%rdi,%r13), %ebx
    subl    $48, %ebx
    addl    %ebx, %r8d
.Las_no1:
    testl   %r14d, %r14d
    js      .Las_no2
    movzbl  (%rsi,%r14), %ebx
    subl    $48, %ebx
    addl    %ebx, %r8d
.Las_no2:
    movl    %r8d, %eax
    xorl    %edx, %edx
    movl    $10, %ebx
    divl    %ebx                    # eax = 新进位，edx = 当前位
    movl    %eax, %r8d
    addb    $48, %dl
    movb    %dl, (%r9,%rcx)
    incl    %ecx
    decl    %r13d
    decl    %r14d
    testl   %r13d, %r13d
    jns     .Las_loop
    testl   %r14d, %r14d
    jns     .Las_loop
    testl   %r8d, %r8d
    jnz     .Las_loop
    xorl    %eax, %eax              # 反转
    leal    -1(%rcx), %edx
.Las_rev:
    cmpl    %edx, %eax
    jge     .Las_finish
    movb    (%r9,%rax), %bl
    movb    (%r9,%rdx), %r8b
    movb    %r8b, (%r9,%rax)
    movb    %bl, (%r9,%rdx)
    incl    %eax
    decl    %edx
    jmp     .Las_rev
.Las_finish:
    movb    $0, (%r9,%rcx)          # 终止符
    movq    %r9, %rax
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbx
    ret
    .size   addStrings, .-addStrings

    .bss
add_strings_buffer:
    .zero   10002

    .section .note.GNU-stack,"",@progbits