; LeetCode 2390. Removing Stars From a String
; char *removeStars(char *s)
; 用栈模拟：普通字符入栈，遇到 '*' 就弹出栈顶。结果写回静态缓冲区。
;
; System V AMD64 ABI: rdi = s, 返回值 rax = 静态缓冲区

default rel

section .bss
rs_buf:
    resb 100002

section .text
global removeStars
removeStars:
    lea     r8, [rel rs_buf]
    xor     ecx, ecx                ; stack pointer
    xor     edx, edx                ; input index
.loop:
    mov     al, [rdi + rdx]
    test    al, al
    jz      .done
    cmp     al, '*'
    je      .star
    mov     [r8 + rcx], al
    inc     ecx
    jmp     .next
.star:
    test    ecx, ecx
    jz      .next
    dec     ecx
.next:
    inc     edx
    jmp     .loop
.done:
    mov     byte [r8 + rcx], 0
    mov     rax, r8
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
