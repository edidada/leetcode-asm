; LeetCode 3210. Find the Encrypted String
; char *getEncryptedString(char *s, int k)
; 设 n 为字符串长度，结果第 i 个字符是 s[(i + k) % n]。
; 结果写入静态缓冲区并补 '\0'。
;
; System V AMD64 ABI: rdi = s, esi = k, 返回值 rax

default rel

section .bss
encrypted_buf:
    resb 128

section .text
global getEncryptedString
getEncryptedString:
    lea     r8, [rel encrypted_buf]

    xor     ecx, ecx
.len:
    cmp     byte [rdi + rcx], 0
    je      .len_done
    inc     ecx
    jmp     .len

.len_done:
    mov     r10d, ecx                   ; n
    mov     eax, esi
    xor     edx, edx
    div     r10d                        ; edx = k % n
    mov     r9d, edx                    ; shift

    xor     ecx, ecx                    ; i = 0
.copy:
    movzx   eax, byte [rdi + rcx]
    test    eax, eax
    je      .done
    mov     edx, ecx
    add     edx, r9d                    ; i + shift
    cmp     edx, r10d
    jl      .no_wrap
    sub     edx, r10d
.no_wrap:
    movzx   eax, byte [rdi + rdx]
    mov     byte [r8 + rcx], al
    inc     ecx
    jmp     .copy

.done:
    mov     byte [r8 + rcx], 0
    mov     rax, r8
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
