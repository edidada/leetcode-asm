; LeetCode 3662. Filter Characters by Frequency
; char *filterCharacters(char *s, int k)
; 先统计 26 个字母的出现次数，再按原顺序保留出现次数小于 k 的字符。
;
; System V AMD64 ABI

default rel

section .bss
align 8
fc_cnt:
    resd 26
fc_out:
    resb 1024

section .text
global filterCharacters
filterCharacters:
    lea     r8, [rel fc_cnt]
    xor     ecx, ecx
.zero:
    cmp     ecx, 26
    jge     .count
    mov     dword [r8 + rcx * 4], 0
    inc     ecx
    jmp     .zero
.count:
    xor     ecx, ecx
.count_loop:
    movzx   eax, byte [rdi + rcx]
    test    al, al
    jz      .build
    sub     eax, 97
    inc     dword [r8 + rax * 4]
    inc     ecx
    jmp     .count_loop
.build:
    lea     r9, [rel fc_out]
    xor     ecx, ecx
    xor     edx, edx
.build_loop:
    movzx   eax, byte [rdi + rcx]
    test    al, al
    jz      .done
    mov     r10d, eax
    sub     r10d, 97
    cmp     dword [r8 + r10 * 4], esi
    jge     .build_next
    mov     byte [r9 + rdx], al
    inc     edx
.build_next:
    inc     ecx
    jmp     .build_loop
.done:
    mov     byte [r9 + rdx], 0
    mov     rax, r9
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
