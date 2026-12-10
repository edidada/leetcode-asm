# LeetCode 2109. Adding Spaces to a String
# char *addSpaces(char *s, int *spaces, int spacesSize)
# 顺序复制字符，在 spaces 指定的下标前插入一个空格。
#
# System V AMD64 ABI: rdi = s, rsi = spaces, edx = spacesSize

    .text
    .globl  addSpaces
    .type   addSpaces, @function
addSpaces:
    leaq    spaces_buffer(%rip), %r8
    xorl    %ecx, %ecx              # source index
    xorl    %r9d, %r9d              # spaces index
    xorl    %r10d, %r10d            # output index
.Las_loop:
    movb    (%rdi,%rcx), %al
    testb   %al, %al
    jz      .Las_done
    cmpl    %edx, %r9d
    jge     .Las_copy
    cmpl    (%rsi,%r9,4), %ecx
    jne     .Las_copy
    movb    $32, (%r8,%r10)
    incl    %r10d
    incl    %r9d
.Las_copy:
    movb    %al, (%r8,%r10)
    incl    %r10d
    incl    %ecx
    jmp     .Las_loop
.Las_done:
    movb    $0, (%r8,%r10)
    movq    %r8, %rax
    ret
    .size   addSpaces, .-addSpaces

    .bss
spaces_buffer:
    .zero   600010

    .section .note.GNU-stack,"",@progbits