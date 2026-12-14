; LeetCode 535. Encode and Decode TinyURL
default rel
section .text
global encode
global decode
extern strdup

; 题面允许无状态实现：直接返回原串副本
encode:
    sub rsp, 8
    call strdup wrt ..plt
    add rsp, 8
    ret

decode:
    sub rsp, 8
    call strdup wrt ..plt
    add rsp, 8
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
