; LeetCode 2433. Find The Original Array of Prefix Xor
; int *findArray(int *pref, int prefSize, int *returnSize)
; 由前缀异或性质得 arr[0] = pref[0]，arr[i] = pref[i] ^ pref[i-1]。
;
; System V AMD64 ABI: rdi = pref, esi = prefSize, rdx = returnSize, 返回值 rax

default rel

section .bss
align 8
fa_result:
    resd 100005

section .text
global findArray
findArray:
    lea     r8, [rel fa_result]
    test    esi, esi
    jz      .empty

    mov     eax, dword [rdi]
    mov     dword [r8], eax

    mov     ecx, 1
.loop:
    cmp     ecx, esi
    jge     .done
    mov     eax, dword [rdi + rcx * 4]
    mov     r9d, dword [rdi + rcx * 4 - 4]
    xor     eax, r9d
    mov     dword [r8 + rcx * 4], eax
    inc     ecx
    jmp     .loop

.done:
    mov     dword [rdx], esi
    mov     rax, r8
    ret
.empty:
    mov     dword [rdx], 0
    mov     rax, r8
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
