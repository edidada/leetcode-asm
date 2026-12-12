# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3463. Check if Digits Are Equal in String After Operations II
    # bool hasSameDigits(char *s)
    # After repeatedly replacing adjacent digits by (a+b)%10, the final two
    # digits are
    #   f0 = sum C(N,i) * d[i]       (i = 0..N)
    #   f1 = sum C(N,i) * d[i+1]     (i = 0..N)
    # with N = len-2.  Compute both modulo 2 and modulo 5 using Lucas'
    # theorem, then combine with CRT.
    #
    # System V AMD64 ABI: rdi = s, return value al
    .section .rodata
bin5:
    .byte 1
    .byte 1, 1
    .byte 1, 2, 1
    .byte 1, 3, 3, 1
    .byte 1, 4, 1, 4, 1
    .bss
    .balign 4
hd_s20:
    .zero 1 * 4
hd_s21:
    .zero 1 * 4
hd_s50:
    .zero 1 * 4
hd_s51:
    .zero 1 * 4
hd_digits:
    .zero 2 * 4
    .text
    .globl hasSameDigits
hasSameDigits:
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    movq %rdi, %r12  # s
    movl $0, hd_s20(%rip)
    movl $0, hd_s21(%rip)
    movl $0, hd_s50(%rip)
    movl $0, hd_s51(%rip)
    xorl %r13d, %r13d
.LhasSameDigitsstrlen:
    cmpb $0, (%r12,%r13,1)
    je .LhasSameDigitslen_done
    incl %r13d
    jmp .LhasSameDigitsstrlen
.LhasSameDigitslen_done:
    cmpl $2, %r13d
    jl .LhasSameDigitsnot_equal
    movl %r13d, %r14d
    subl $2, %r14d  # N
    xorl %ebx, %ebx  # i
.LhasSameDigitsmain_loop:
    cmpl %r14d, %ebx
    jg .LhasSameDigitsmain_done
    movzbl (%r12,%rbx,1), %r8d
    subl $48, %r8d  # d[i]
    leaq 1(%rbx), %rax
    movzbl (%r12,%rax,1), %r9d
    subl $48, %r9d  # d[i+1]
    # C(N,i) mod 2 is 1 iff i is a submask of N
    movq %r14, %rax
    notq %rax
    andq %rbx, %rax
    jnz .LhasSameDigitsskip_mod2
    movl %r8d, %eax
    andl $1, %eax
    xorl %eax, hd_s20(%rip)
    movl %r9d, %eax
    andl $1, %eax
    xorl %eax, hd_s21(%rip)
.LhasSameDigitsskip_mod2:
    # C(N,i) mod 5 via Lucas
    movl $1, %r10d  # coefficient
    movq %rbx, %rdi  # remaining i
    movq %r14, %rsi  # remaining N
.LhasSameDigitslucas:
    movq %rsi, %rax
    orq %rdi, %rax
    jz .LhasSameDigitslucas_done
    movq %rsi, %rax
    xorl %edx, %edx
    movl $5, %ecx
    divq %rcx
    movq %rdx, %r11  # a = N % 5
    movq %rdi, %rax
    xorl %edx, %edx
    divq %rcx
    cmpq %r11, %rdx  # b > a ?
    ja .LhasSameDigitscoeff_zero
    movq %r11, %rax
    leaq 1(%rax), %rax
    imulq %r11, %rax
    shrq $1, %rax
    addq %rdx, %rax
    leaq bin5(%rip), %rcx
    movzbl (%rcx,%rax,1), %eax
    imull %eax, %r10d
    movl %r10d, %eax
    xorl %edx, %edx
    movl $5, %ecx
    divl %ecx
    movl %edx, %r10d
    movq %rsi, %rax
    xorl %edx, %edx
    movl $5, %ecx
    divq %rcx
    movq %rax, %rsi  # N /= 5
    movq %rdi, %rax
    xorl %edx, %edx
    divq %rcx
    movq %rax, %rdi  # i /= 5
    jmp .LhasSameDigitslucas
.LhasSameDigitscoeff_zero:
    xorl %r10d, %r10d
.LhasSameDigitslucas_done:
    movl %r8d, %eax
    imull %r10d, %eax
    addl hd_s50(%rip), %eax
    xorl %edx, %edx
    movl $5, %ecx
    divl %ecx
    movl %edx, hd_s50(%rip)
    movl %r9d, %eax
    imull %r10d, %eax
    addl hd_s51(%rip), %eax
    xorl %edx, %edx
    movl $5, %ecx
    divl %ecx
    movl %edx, hd_s51(%rip)
    incl %ebx
    jmp .LhasSameDigitsmain_loop
.LhasSameDigitsmain_done:
    # CRT: x = s5 or s5 + 5, whichever has parity s2
    movl hd_s20(%rip), %eax
    movl hd_s50(%rip), %ecx
    movl %ecx, %edx
    andl $1, %edx
    cmpl %eax, %edx
    je .LhasSameDigitsdigit0_ready
    addl $5, %ecx
.LhasSameDigitsdigit0_ready:
    movl %ecx, hd_digits(%rip)
    movl hd_s21(%rip), %eax
    movl hd_s51(%rip), %ecx
    movl %ecx, %edx
    andl $1, %edx
    cmpl %eax, %edx
    je .LhasSameDigitsdigit1_ready
    addl $5, %ecx
.LhasSameDigitsdigit1_ready:
    movl %ecx, hd_digits+4(%rip)
    movl hd_digits(%rip), %eax
    cmpl hd_digits+4(%rip), %eax
    sete %al
    movzbl %al, %eax
    jmp .LhasSameDigitsout
.LhasSameDigitsnot_equal:
    xorl %eax, %eax
.LhasSameDigitsout:
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

