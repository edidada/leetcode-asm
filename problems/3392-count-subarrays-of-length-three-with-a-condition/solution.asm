; LeetCode 3392. Count Subarrays of Length Three With a Condition
; int countSubarrays(int *nums, int numsSize)
; 枚举 i，判断 (nums[i] + nums[i+1]) * 2 是否等于 nums[i+2]。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize, 返回值 eax

default rel

section .text
global countSubarrays
countSubarrays:
    xor     eax, eax                ; 计数
    xor     ecx, ecx                ; i
    lea     r8d, [rsi - 2]          ; 最多到 numsSize - 3

.loop:
    cmp     ecx, r8d
    jge     .done
    mov     edx, dword [rdi + rcx*4]
    add     edx, dword [rdi + rcx*4 + 4]
    add     edx, edx
    cmp     edx, dword [rdi + rcx*4 + 8]
    jne     .next
    inc     eax
.next:
    inc     ecx
    jmp     .loop

.done:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
