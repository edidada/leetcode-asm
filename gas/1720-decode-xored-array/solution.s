# LeetCode 1720. Decode XORed Array
# int *decode(int *encoded, int encodedSize, int first, int *returnSize)
# result[0] = first，result[i+1] = result[i] ^ encoded[i]。
#
# System V AMD64 ABI: rdi = encoded, esi = encodedSize,
#                     edx = first, rcx = returnSize

    .text
    .globl  decode
    .type   decode, @function
decode:
    leaq    decode_buffer(%rip), %r8
    movl    %esi, %eax
    incl    %eax
    movl    %eax, (%rcx)            # *returnSize = encodedSize + 1
    movl    %edx, (%r8)             # result[0] = first
    xorl    %r9d, %r9d              # i = 0

.Ldc_loop:
    cmpl    %esi, %r9d
    jge     .Ldc_done
    movl    (%r8,%r9,4), %eax
    xorl    (%rdi,%r9,4), %eax
    movl    %eax, 4(%r8,%r9,4)
    incl    %r9d
    jmp     .Ldc_loop

.Ldc_done:
    movq    %r8, %rax
    ret
    .size   decode, .-decode

    .bss
    .align  4
decode_buffer:
    .zero   40004

    .section .note.GNU-stack,"",@progbits