; LeetCode 303. Range Sum Query - Immutable
; void buildPrefix(int *nums, int n, int *pref)
; int  sumRange(int *pref, int left, int right)
; 前缀和。
;
; System V AMD64 ABI: buildPrefix(rdi, esi, rdx)
;                     sumRange(rdi, esi, edx)

default rel

section .text
global buildPrefix
buildPrefix:
    mov     dword [rdx], 0
    xor     ecx, ecx
.loop:
    cmp     ecx, esi
    jge     .done
    mov     eax, dword [rdx + rcx*4]
    add     eax, dword [rdi + rcx*4]
    mov     dword [rdx + rcx*4 + 4], eax
    inc     ecx
    jmp     .loop
.done:
    ret

global sumRange
sumRange:
    mov     eax, dword [rdi + rdx*4 + 4]
    sub     eax, dword [rdi + rsi*4]
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
