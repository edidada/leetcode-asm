; LeetCode 3737. Count Subarrays With Majority Element I
; int countMajoritySubarrays(int *nums, int numsSize, int target)
; n <= 1000，枚举左右端点并统计 target 出现次数，条件为 2 * count > 长度。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize, edx = target

default rel

section .text
global countMajoritySubarrays
countMajoritySubarrays:
    xor     r8d, r8d                ; 答案
    xor     ecx, ecx                ; l
.outer:
    cmp     ecx, esi
    jge     .done
    xor     r9d, r9d                ; target 出现次数
    mov     r10d, ecx               ; r
.inner:
    cmp     r10d, esi
    jge     .next_l
    cmp     dword [rdi + r10*4], edx
    jne     .nf
    inc     r9d
.nf:
    lea     eax, [r9 + r9]          ; 2 * count
    mov     r11d, r10d
    sub     r11d, ecx
    inc     r11d                    ; 长度
    cmp     eax, r11d
    jle     .rn
    inc     r8d
.rn:
    inc     r10d
    jmp     .inner
.next_l:
    inc     ecx
    jmp     .outer
.done:
    mov     eax, r8d
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
