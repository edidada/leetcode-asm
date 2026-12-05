; LeetCode 3258. Count Substrings That Satisfy K-Constraint I
; int countKConstraintSubstrings(char *s, int k)
; 枚举所有子串，统计其中 0 的个数与 1 的个数，
; 只要满足 zeros <= k 或 ones <= k 就计入答案。
;
; System V AMD64 ABI: rdi = s, esi = k, 返回值 eax

default rel

section .text
global countKConstraintSubstrings
countKConstraintSubstrings:
    xor     eax, eax                    ; answer
    xor     ecx, ecx                    ; start index i

.outer:
    movzx   edx, byte [rdi + rcx]
    test    edx, edx
    je      .done
    xor     r8d, r8d                    ; zeros in s[i..j]
    xor     r9d, r9d                    ; ones in s[i..j]
    mov     r10d, ecx                   ; end index j

.inner:
    movzx   edx, byte [rdi + r10]
    test    edx, edx
    je      .next_i
    cmp     edx, '0'
    jne     .one
    inc     r8d
    jmp     .check
.one:
    inc     r9d

.check:
    cmp     r8d, esi
    jle     .valid                      ; zeros <= k
    cmp     r9d, esi
    jle     .valid                      ; ones <= k
    jmp     .next_i                     ; both exceed k, longer ones also fail

.valid:
    inc     eax
    inc     r10d
    jmp     .inner

.next_i:
    inc     ecx
    jmp     .outer

.done:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
