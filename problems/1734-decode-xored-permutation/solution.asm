; LeetCode 1734. Decode XORed Permutation
; int *decode(int *encoded, int encodedSize, int *returnSize)
; 由 encode[i] = perm[i] ^ perm[i+1] 还原排列。
; 先求 1..n 的异或和 X，再异或所有奇数下标的 encoded，
; 得到 perm[0]；之后依次递推即可。
;
; System V AMD64 ABI: rdi = encoded, esi = encodedSize, rdx = returnSize

default rel

section .bss
align 4
dp_result:
    resd 100005

section .text
global decode
decode:
    lea     r9, [rel dp_result]

    ; X = 1 ^ 2 ^ ... ^ n
    mov     ecx, esi
    inc     ecx                     ; n
    xor     r8d, r8d
    mov     eax, 1
.xor_all:
    cmp     eax, ecx
    jg      .xor_done
    xor     r8d, eax
    inc     eax
    jmp     .xor_all

.xor_done:
    ; 异或奇数下标的 encoded，得到 perm[0]
    mov     eax, 1
.odd_loop:
    cmp     eax, esi
    jge     .first
    xor     r8d, [rdi + rax*4]
    add     eax, 2
    jmp     .odd_loop

.first:
    mov     [r9], r8d
    xor     eax, eax
.copy:
    cmp     eax, esi
    jge     .done
    mov     r10d, [r9 + rax*4]
    xor     r10d, [rdi + rax*4]
    mov     [r9 + rax*4 + 4], r10d
    inc     eax
    jmp     .copy

.done:
    mov     [rdx], ecx
    mov     rax, r9
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
