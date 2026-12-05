; LeetCode 1108. Defanging an IP Address
; char *defangIPaddr(char *address)
; 把每个 '.' 替换成 "[.]"。
;
; System V AMD64 ABI: rdi = address, 返回值 rax

default rel

section .bss
defang_buffer:
    resb 64

section .text
global defangIPaddr
defangIPaddr:
    lea     r8, [rel defang_buffer]
    xor     ecx, ecx

.loop:
    mov     al, byte [rdi]
    test    al, al
    jz      .done
    cmp     al, '.'
    jne     .copy
    mov     byte [r8 + rcx], '['
    mov     byte [r8 + rcx + 1], '.'
    mov     byte [r8 + rcx + 2], ']'
    add     ecx, 3
    inc     rdi
    jmp     .loop

.copy:
    mov     byte [r8 + rcx], al
    inc     ecx
    inc     rdi
    jmp     .loop

.done:
    mov     byte [r8 + rcx], 0
    mov     rax, r8
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
