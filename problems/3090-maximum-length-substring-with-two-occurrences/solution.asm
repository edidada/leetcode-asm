; LeetCode 3090. Maximum Length Substring With Two Occurrences
; int maximumLengthSubstring(char *s)
; 滑动窗口，保证窗口内每个字符出现次数不超过 2。
;
; System V AMD64 ABI: rdi = s, 返回值 eax

default rel

section .text
global maximumLengthSubstring
maximumLengthSubstring:
    sub     rsp, 128
    mov     r8, rdi                 ; s

    mov     rdi, rsp
    xor     eax, eax
    mov     ecx, 26
    rep stosd                       ; 清空 26 个计数器

    xor     r9d, r9d                ; left
    xor     r10d, r10d              ; right
    xor     r11d, r11d              ; best

.loop:
    movzx   eax, byte [r8 + r10]
    test    al, al
    jz      .done
    sub     eax, 'a'
    mov     ecx, dword [rsp + rax*4]
    inc     ecx
    mov     dword [rsp + rax*4], ecx

.shrink:
    cmp     ecx, 2
    jle     .window_ok
    movzx   edx, byte [r8 + r9]
    sub     edx, 'a'
    dec     dword [rsp + rdx*4]
    inc     r9d
    mov     ecx, dword [rsp + rax*4]
    jmp     .shrink

.window_ok:
    mov     edx, r10d
    sub     edx, r9d
    inc     edx
    cmp     edx, r11d
    jle     .advance
    mov     r11d, edx

.advance:
    inc     r10d
    jmp     .loop

.done:
    mov     eax, r11d
    add     rsp, 128
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
