; LeetCode 3427. Sum of Variable Length Subarrays
; int subarraySum(int *nums, int numsSize)
; nums[i] is contained in exactly (i + 1) * (n - i) subarrays, so the
; answer is sum(nums[i] * (i + 1) * (n - i)).
;
; System V AMD64 ABI: rdi = nums, esi = numsSize, return value eax

default rel

section .text
global subarraySum
subarraySum:
    xor     r8d, r8d                ; total
    xor     ecx, ecx                ; i
.loop:
    cmp     ecx, esi
    jge     .done
    movsxd  rdx, dword [rdi + rcx*4]
    lea     r9, [rcx + 1]           ; i + 1
    mov     r10d, esi
    sub     r10d, ecx               ; n - i
    imul    r9, r10
    imul    rdx, r9
    add     r8, rdx
    inc     ecx
    jmp     .loop
.done:
    mov     eax, r8d
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
