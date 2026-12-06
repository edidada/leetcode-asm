; LeetCode 205. Isomorphic Strings
; bool isIsomorphic(char *s, char *t)
; 双向映射表：s 的字符只能固定映射到 t 的同一字符，反之亦然。
;
; System V AMD64 ABI

default rel

section .bss
iso_map_s:
    resb 256
iso_map_t:
    resb 256

section .text
global isIsomorphic
isIsomorphic:
    push    rbx
    push    r12
    lea     r8, [rel iso_map_s]
    lea     r9, [rel iso_map_t]
    mov     rbx, rdi
    mov     r12, rsi
    xor     ecx, ecx
.clr:
    mov     byte [r8 + rcx], 0
    mov     byte [r9 + rcx], 0
    inc     ecx
    cmp     ecx, 256
    jl      .clr
    mov     rdi, rbx
    mov     rsi, r12
.loop:
    movzx   eax, byte [rdi]
    movzx   edx, byte [rsi]
    test    al, al
    jz      .tail
    test    dl, dl
    jz      .no
    movzx   ecx, byte [r8 + rax]
    test    ecx, ecx
    jnz     .have_s
    mov     byte [r8 + rax], dl
    jmp     .check_t
.have_s:
    cmp     ecx, edx
    jne     .no
.check_t:
    movzx   ecx, byte [r9 + rdx]
    test    ecx, ecx
    jnz     .have_t
    mov     byte [r9 + rdx], al
    jmp     .next
.have_t:
    cmp     ecx, eax
    jne     .no
.next:
    inc     rdi
    inc     rsi
    jmp     .loop
.tail:
    test    dl, dl
    jnz     .no
    mov     eax, 1
    pop     r12
    pop     rbx
    ret
.no:
    xor     eax, eax
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
