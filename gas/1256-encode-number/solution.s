# LeetCode 1256. Encode Number
# char *encode(int num)
# 把 num+1 写成二进制，然后去掉最高位的 1，剩下的比特串就是答案。
#
# System V AMD64 ABI: edi = num, 返回值 rax = 字符串指针

    .text
    .globl  encode
    .type   encode, @function
encode:
    leaq    encode_buffer(%rip), %r9
    leal    1(%rdi), %eax           # n = num + 1
    movl    $1, %r8d                # 最高位掩码

.Len_find:
    leal    (%r8,%r8), %edx
    cmpl    %eax, %edx
    ja      .Len_found
    movl    %edx, %r8d
    jmp     .Len_find

.Len_found:
    shrl    $1, %r8d                # 跳过最高位的 1
    xorl    %ecx, %ecx
.Len_loop:
    testl   %r8d, %r8d
    jz      .Len_term
    movl    %eax, %edx
    andl    %r8d, %edx
    setne   %dl
    addb    $48, %dl                # '0'
    movb    %dl, (%r9,%rcx)
    incl    %ecx
    shrl    $1, %r8d
    jmp     .Len_loop

.Len_term:
    movb    $0, (%r9,%rcx)
    movq    %r9, %rax
    ret
    .size   encode, .-encode

    .bss
encode_buffer:
    .zero   64

    .section .note.GNU-stack,"",@progbits