# LeetCode 1528. Shuffle String
# char *restoreString(char *s, int *indices, int n)
# 把 s[i] 放到结果缓冲区 indices[i] 的位置。
#
# System V AMD64 ABI: rdi = s, rsi = indices, edx = n, 返回值 rax

    .text
    .globl  restoreString
    .type   restoreString, @function
restoreString:
    movl    %edx, %r10d
    leaq    restore_buffer(%rip), %r8
    xorl    %ecx, %ecx

.Lrs_loop:
    cmpl    %r10d, %ecx
    jge     .Lrs_done
    movl    (%rsi,%rcx,4), %eax
    movb    (%rdi,%rcx), %r9b
    movb    %r9b, (%r8,%rax)
    incl    %ecx
    jmp     .Lrs_loop

.Lrs_done:
    movb    $0, (%r8,%r10)
    movq    %r8, %rax
    ret
    .size   restoreString, .-restoreString

    .bss
restore_buffer:
    .zero   101

    .section .note.GNU-stack,"",@progbits