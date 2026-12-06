; LeetCode 1021. Remove Outermost Parentheses
; char *removeOuterParentheses(char *s)
; 用一个深度计数器：只有在深度大于 0 时才把字符写入结果缓冲区。
;
; System V AMD64 ABI

default rel

section .bss
rop_res:
    resb 100001

section .text
global removeOuterParentheses
removeOuterParentheses:
    lea     r8, [rel rop_res]
    xor     ecx, ecx
    xor     edx, edx
    xor     r9d, r9d
.loop:
    mov     al, byte [rdi + rcx]
    test    al, al
    jz      .done
    cmp     al, 40
    jne     .close
    test    edx, edx
    jz      .open_skip
    mov     byte [r8 + r9], al
    inc     r9d
.open_skip:
    inc     edx
    jmp     .next
.close:
    dec     edx
    test    edx, edx
    jz      .next
    mov     byte [r8 + r9], al
    inc     r9d
.next:
    inc     ecx
    jmp     .loop
.done:
    mov     byte [r8 + r9], 0
    mov     rax, r8
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
