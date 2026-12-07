; LeetCode 3084. Count Substrings Starting and Ending with Given Character
; long long countSubstrings(char *s, char c)
; 设 c 在 s 中出现 k 次，则起点和终点都在这些位置中的子串有
; k * (k + 1) / 2 个。
;
; System V AMD64 ABI: rdi = s, sil = c, 返回值 rax

default rel

section .text
global countSubstrings
countSubstrings:
    xor     eax, eax                ; k
    xor     ecx, ecx
.loop:
    mov     dl, byte [rdi + rcx]
    test    dl, dl
    jz      .done
    cmp     dl, sil
    jne     .next
    inc     eax
.next:
    inc     ecx
    jmp     .loop
.done:
    mov     edx, eax
    inc     edx                     ; k + 1
    imul    rax, rdx                ; k * (k + 1)
    shr     rax, 1
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
