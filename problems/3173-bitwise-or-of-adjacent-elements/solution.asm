; LeetCode 3173. Bitwise OR of Adjacent Elements
; int *orArray(int *nums, int numsSize, int *returnSize)
; 结果数组长度为 n-1，res[i] = nums[i] | nums[i+1]。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize, rdx = returnSize

default rel

section .bss
align 4
oa_res:
    resd 100005

section .text
global orArray
orArray:
    lea     r8, [rel oa_res]
    xor     ecx, ecx
    cmp     esi, 1
    jle     .store_size
    mov     ecx, esi
    dec     ecx
.store_size:
    mov     dword [rdx], ecx
    test    ecx, ecx
    jle     .done
    xor     r9d, r9d
.loop:
    mov     eax, dword [rdi + r9*4]
    or      eax, dword [rdi + r9*4 + 4]
    mov     dword [r8 + r9*4], eax
    inc     r9d
    cmp     r9d, ecx
    jl      .loop
.done:
    mov     rax, r8
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
