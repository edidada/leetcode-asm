; LeetCode 3423. Maximum Difference Between Adjacent Elements in a Circular Array
; int maxAdjacentDistance(int *nums, int numsSize)
; 对每个 i 计算 |nums[i] - nums[(i+1) % n]|，取最大值。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize, 返回值 eax

default rel

section .text
global maxAdjacentDistance
maxAdjacentDistance:
    xor     eax, eax                ; best = 0
    xor     ecx, ecx                ; i

.loop:
    cmp     ecx, esi
    jge     .done
    lea     edx, [rcx + 1]          ; j = i + 1
    cmp     edx, esi
    jne     .have_j
    xor     edx, edx                ; 环形回绕到 0
.have_j:
    mov     r8d, dword [rdi + rcx*4]
    sub     r8d, dword [rdi + rdx*4]
    mov     r9d, r8d
    sar     r9d, 31
    xor     r8d, r9d
    sub     r8d, r9d                ; r8d = |差值|
    cmp     r8d, eax
    cmovg   eax, r8d
    inc     ecx
    jmp     .loop

.done:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
