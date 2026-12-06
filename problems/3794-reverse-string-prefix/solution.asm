; LeetCode 3794. Reverse String Prefix
; char *reversePrefix(char *s, int k)
; 把前 k 个字符反转写回静态缓冲区，其余字符原样复制。
;
; System V AMD64 ABI

default rel

section .bss
align 8
rp_out:
    resb 128

section .text
global reversePrefix
reversePrefix:
    lea     r8, [rel rp_out]
    xor     ecx, ecx
.copy_len:
    cmp     byte [rdi + rcx], 0
    je      .copy_len_done
    inc     ecx
    jmp     .copy_len
.copy_len_done:
    mov     r9d, ecx
    xor     ecx, ecx
.prefix:
    cmp     ecx, esi
    jge     .suffix
    mov     eax, esi
    dec     eax
    sub     eax, ecx
    mov     dl, byte [rdi + rax]
    mov     byte [r8 + rcx], dl
    inc     ecx
    jmp     .prefix
.suffix:
    cmp     ecx, r9d
    jge     .done
    mov     dl, byte [rdi + rcx]
    mov     byte [r8 + rcx], dl
    inc     ecx
    jmp     .suffix
.done:
    mov     byte [r8 + r9], 0
    mov     rax, r8
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
