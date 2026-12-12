# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3602. Hexadecimal and Hexatrigesimal Conversion
    # char *concatHex36(int n)
    # 先把 n^2 转成十六进制，再把 n^3 转成三十六进制，拼接到静态缓冲区。
    #
    # System V AMD64 ABI: edi = n
    .bss
    .balign 1
hex36_buffer:
    .zero 64 * 1
    .text
    .globl concatHex36
concatHex36:
    movl %edi, %r9d  # n
    leaq hex36_buffer(%rip), %r8
    # ---- n^2 in base 16 ----
    movl %r9d, %eax
    imull %eax, %eax
    movl $16, %ecx
    xorl %r10d, %r10d  # digit count
.LconcatHex36gen1:
    xorl %edx, %edx
    divl %ecx
    cmpl $10, %edx
    jl .LconcatHex36g1_num
    addl $55, %edx
    jmp .LconcatHex36g1_put
.LconcatHex36g1_num:
    addl $48, %edx
.LconcatHex36g1_put:
    movb %dl, (%r8)
    incq %r8
    incl %r10d
    testl %eax, %eax
    jnz .LconcatHex36gen1
    movq %r8, %r11
    subq %r10, %r11
    leaq -1(%r8), %rsi
    movq %r11, %rdi
.LconcatHex36rev1:
    cmpq %rsi, %rdi
    jae .LconcatHex36rev1_done
    movb (%rdi), %al
    movb (%rsi), %dl
    movb %dl, (%rdi)
    movb %al, (%rsi)
    incq %rdi
    decq %rsi
    jmp .LconcatHex36rev1
.LconcatHex36rev1_done:
    # ---- n^3 in base 36 ----
    movl %r9d, %eax
    imull %r9d, %eax
    imull %r9d, %eax
    movl $36, %ecx
    xorl %r10d, %r10d
.LconcatHex36gen2:
    xorl %edx, %edx
    divl %ecx
    cmpl $10, %edx
    jl .LconcatHex36g2_num
    addl $55, %edx
    jmp .LconcatHex36g2_put
.LconcatHex36g2_num:
    addl $48, %edx
.LconcatHex36g2_put:
    movb %dl, (%r8)
    incq %r8
    incl %r10d
    testl %eax, %eax
    jnz .LconcatHex36gen2
    movq %r8, %r11
    subq %r10, %r11
    leaq -1(%r8), %rsi
    movq %r11, %rdi
.LconcatHex36rev2:
    cmpq %rsi, %rdi
    jae .LconcatHex36rev2_done
    movb (%rdi), %al
    movb (%rsi), %dl
    movb %dl, (%rdi)
    movb %al, (%rsi)
    incq %rdi
    decq %rsi
    jmp .LconcatHex36rev2
.LconcatHex36rev2_done:
    movb $0, (%r8)
    leaq hex36_buffer(%rip), %rax
    ret
    .section .note.GNU-stack,"",@progbits

