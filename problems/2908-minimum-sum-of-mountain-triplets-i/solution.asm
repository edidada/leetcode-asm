; LeetCode 2908. Minimum Sum of Mountain Triplets I
; int minimumSumMountain(int *nums, int numsSize)
; 暴力枚举 i < j < k，要求 nums[i] < nums[j] 且 nums[k] < nums[j]，
; 取 nums[i] + nums[j] + nums[k] 的最小值。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize, 返回值 eax

default rel

section .text
global minimumSumMountain
minimumSumMountain:
    mov     eax, 0x7fffffff         ; 最小和
    mov     ecx, 1                  ; i
.outer:
    lea     edx, [rsi - 2]
    cmp     ecx, edx
    jge     .done
    mov     r8d, ecx
    inc     r8d                     ; j
.middle:
    lea     edx, [rsi - 1]
    cmp     r8d, edx
    jge     .next_i
    mov     r9d, dword [rdi + rcx*4]
    cmp     r9d, dword [rdi + r8*4]
    jge     .next_j                 ; 需要 nums[i] < nums[j]
    mov     r10d, r8d
    inc     r10d                    ; k
.inner:
    cmp     r10d, esi
    jge     .next_j
    mov     r11d, dword [rdi + r10*4]
    cmp     r11d, dword [rdi + r8*4]
    jge     .next_k                 ; 需要 nums[k] < nums[j]
    mov     edx, dword [rdi + rcx*4]
    add     edx, dword [rdi + r8*4]
    add     edx, r11d
    cmp     edx, eax
    jge     .next_k
    mov     eax, edx
.next_k:
    inc     r10d
    jmp     .inner
.next_j:
    inc     r8d
    jmp     .middle
.next_i:
    inc     ecx
    jmp     .outer

.done:
    cmp     eax, 0x7fffffff
    jne     .ret
    mov     eax, -1
.ret:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
