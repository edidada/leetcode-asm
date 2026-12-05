; LeetCode 2006. Count Number of Pairs With Absolute Difference K
; int countKDifference(int *nums, int numsSize, int k)
; 枚举 i < j，统计 |nums[i] - nums[j]| == k 的数对。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize, edx = k, 返回值 eax

default rel

section .text
global countKDifference
countKDifference:
    mov     r10d, edx               ; k
    xor     eax, eax                ; count = 0
    xor     ecx, ecx                ; i = 0

.outer:
    cmp     ecx, esi
    jge     .done
    mov     edx, ecx
    inc     edx                     ; j = i + 1

.inner:
    cmp     edx, esi
    jge     .next_i
    mov     r8d, dword [rdi + rcx*4]
    sub     r8d, dword [rdi + rdx*4]
    test    r8d, r8d
    jns     .abs_done
    neg     r8d

.abs_done:
    cmp     r8d, r10d
    jne     .skip
    inc     eax

.skip:
    inc     edx
    jmp     .inner

.next_i:
    inc     ecx
    jmp     .outer

.done:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
