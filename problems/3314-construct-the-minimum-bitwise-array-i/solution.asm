; LeetCode 3314. Construct the Minimum Bitwise Array I
; int *minBitwiseArray(int *nums, int numsSize, int *returnSize)
; 对每个数暴力枚举 x，找到最小的 x 使 x | (x + 1) == nums[i]。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize, rdx = returnSize

default rel

section .bss
align 4
t3314_res:
    resd 1005

section .text
global minBitwiseArray
minBitwiseArray:
    mov     dword [rdx], esi        ; *returnSize = numsSize
    lea     r8, [rel t3314_res]
    xor     ecx, ecx
.loop:
    cmp     ecx, esi
    jge     .done
    mov     eax, dword [rdi + rcx*4] ; v
    xor     edx, edx                 ; x
.try:
    cmp     edx, eax
    jge     .none
    lea     r9d, [rdx + 1]
    mov     r10d, edx
    or      r10d, r9d
    cmp     r10d, eax
    je      .found
    inc     edx
    jmp     .try
.found:
    mov     dword [r8 + rcx*4], edx
    jmp     .next
.none:
    mov     dword [r8 + rcx*4], -1
.next:
    inc     ecx
    jmp     .loop
.done:
    mov     rax, r8
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
