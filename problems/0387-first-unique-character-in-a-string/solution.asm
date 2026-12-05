; LeetCode 387. First Unique Character in a String
; int firstUniqChar(char *s)
; 统计 26 个字母出现次数，再找第一个次数为 1 的下标。
;
; System V AMD64 ABI: rdi = s, 返回值 eax

default rel

section .bss
align 4
unique_counts:
    resd 26

section .text
global firstUniqChar
firstUniqChar:
    lea     r8, [rel unique_counts]
    xor     ecx, ecx
.zero:
    mov     dword [r8 + rcx*4], 0
    inc     ecx
    cmp     ecx, 26
    jl      .zero

    xor     ecx, ecx
.count:
    movzx   eax, byte [rdi + rcx]
    test    al, al
    jz      .scan
    sub     eax, 'a'
    inc     dword [r8 + rax*4]
    inc     ecx
    jmp     .count

.scan:
    xor     ecx, ecx
.scan_loop:
    movzx   eax, byte [rdi + rcx]
    test    al, al
    jz      .not_found
    sub     eax, 'a'
    cmp     dword [r8 + rax*4], 1
    je      .found
    inc     ecx
    jmp     .scan_loop

.found:
    mov     eax, ecx
    ret

.not_found:
    mov     eax, -1
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
