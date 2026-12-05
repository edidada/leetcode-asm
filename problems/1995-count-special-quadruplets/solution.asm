; LeetCode 1995. Count Special Quadruplets
; int countQuadruplets(int *nums, int numsSize)
; 暴力枚举 i < j < k < l，统计 nums[i] + nums[j] + nums[k] == nums[l] 的四元组。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize, 返回值 eax

default rel

section .text
global countQuadruplets
countQuadruplets:
    xor     eax, eax                ; count = 0
    xor     r8d, r8d                ; i = 0

.loop_i:
    cmp     r8d, esi
    jge     .done
    mov     r9d, r8d
    inc     r9d                     ; j = i + 1

.loop_j:
    cmp     r9d, esi
    jge     .next_i
    mov     r10d, r9d
    inc     r10d                    ; k = j + 1

.loop_k:
    cmp     r10d, esi
    jge     .next_j
    mov     r11d, r10d
    inc     r11d                    ; l = k + 1

.loop_l:
    cmp     r11d, esi
    jge     .next_k
    mov     ecx, dword [rdi + r8*4]
    add     ecx, dword [rdi + r9*4]
    add     ecx, dword [rdi + r10*4]
    cmp     ecx, dword [rdi + r11*4]
    jne     .skip_l
    inc     eax

.skip_l:
    inc     r11d
    jmp     .loop_l

.next_k:
    inc     r10d
    jmp     .loop_k

.next_j:
    inc     r9d
    jmp     .loop_j

.next_i:
    inc     r8d
    jmp     .loop_i

.done:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
