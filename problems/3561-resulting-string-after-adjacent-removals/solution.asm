; LeetCode 3561. Resulting String After Adjacent Removals
; char *resultingString(char *s)
; 用栈扫描：栈顶与当前字符在字母表上相邻（含 a/z 环绕）就弹出，否则入栈，栈内容即最终结果。
;
; System V AMD64 ABI

default rel

section .bss
align 8
ra_buf:
    resb 100002

section .text
global resultingString
resultingString:
    lea     r8, [rel ra_buf]
    xor     ecx, ecx
    xor     edx, edx
.loop:
    movzx   eax, byte [rdi + rdx]
    test    al, al
    jz      .done
    test    ecx, ecx
    jz      .push
    movzx   r9d, byte [r8 + rcx - 1]
    mov     r10d, eax
    sub     r10d, r9d
    cmp     r10d, 1
    je      .pop
    cmp     r10d, -1
    je      .pop
    cmp     r10d, 25
    je      .pop
    cmp     r10d, -25
    je      .pop
.push:
    mov     byte [r8 + rcx], al
    inc     ecx
    inc     edx
    jmp     .loop
.pop:
    dec     ecx
    inc     edx
    jmp     .loop
.done:
    mov     byte [r8 + rcx], 0
    mov     rax, r8
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
