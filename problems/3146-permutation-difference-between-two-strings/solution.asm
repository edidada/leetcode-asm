; LeetCode 3146. Permutation Difference between Two Strings
; int findPermutationDifference(char *s, char *t)
; 先记录 t 中每个字母的下标，再遍历 s，累加 |i - pos(s[i])|。
;
; System V AMD64 ABI: rdi = s, rsi = t, 返回值 eax

default rel

section .bss
perm_pos:
    resd 26

section .text
global findPermutationDifference
findPermutationDifference:
    lea     r8, [rel perm_pos]

    xor     ecx, ecx
.fill:
    movzx   edx, byte [rsi + rcx]       ; t[i]
    test    edx, edx
    je      .scan_init
    sub     edx, 'a'
    mov     dword [r8 + rdx*4], ecx     ; pos[letter] = i
    inc     ecx
    jmp     .fill

.scan_init:
    xor     eax, eax                    ; sum = 0
    xor     ecx, ecx                    ; i = 0
.scan:
    movzx   edx, byte [rdi + rcx]       ; s[i]
    test    edx, edx
    je      .done
    sub     edx, 'a'
    mov     r9d, dword [r8 + rdx*4]     ; pos in t
    sub     r9d, ecx                    ; pos - i
    mov     r10d, r9d
    sar     r10d, 31
    xor     r9d, r10d
    sub     r9d, r10d                   ; |pos - i|
    add     eax, r9d
    inc     ecx
    jmp     .scan

.done:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
