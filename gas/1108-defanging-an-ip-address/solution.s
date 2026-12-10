# LeetCode 1108. Defanging an IP Address
# char *defangIPaddr(char *address)
# GAS (AT&T syntax) / System V AMD64 ABI
# rdi = address, 返回值 rax
# 把每个 '.' 替换成 "[.]"

    .text
    .globl  defangIPaddr
    .type   defangIPaddr, @function
defangIPaddr:
    leaq    defang_buffer(%rip), %r8
    xorl    %ecx, %ecx
.Ldf_loop:
    movb    (%rdi), %al
    testb   %al, %al
    jz      .Ldf_done
    cmpb    $46, %al                # '.'
    jne     .Ldf_copy
    movb    $91, (%r8,%rcx)         # '['
    movb    $46, 1(%r8,%rcx)
    movb    $93, 2(%r8,%rcx)        # ']'
    addl    $3, %ecx
    incq    %rdi
    jmp     .Ldf_loop
.Ldf_copy:
    movb    %al, (%r8,%rcx)
    incl    %ecx
    incq    %rdi
    jmp     .Ldf_loop
.Ldf_done:
    movb    $0, (%r8,%rcx)
    movq    %r8, %rax
    ret
    .size   defangIPaddr, .-defangIPaddr

    .bss
defang_buffer:
    .zero   64

    .section .note.GNU-stack,"",@progbits