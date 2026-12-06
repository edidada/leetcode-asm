; LeetCode 1793. Maximum Score of a Good Subarray
; int maximumScore(int *nums, int numsSize, int k)
; 最优子数组一定包含下标 k。从 [k, k] 开始向两侧扩展，每次把较小的一侧纳入，
; 维护区间最小值 mn，分数为 mn * 区间长度，取最大值。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize, edx = k, 返回值 eax

default rel

section .text
global maximumScore
maximumScore:
    mov     r10d, dword [rdi + rdx*4] ; mn = nums[k]
    mov     r11d, r10d                ; best
    mov     ecx, edx                  ; i = k
    mov     r9d, edx                  ; j = k

.loop:
    test    ecx, ecx
    jg      .can_left
    mov     eax, esi
    dec     eax
    cmp     r9d, eax
    jge     .done
    jmp     .expand_right

.can_left:
    mov     eax, esi
    dec     eax
    cmp     r9d, eax
    jge     .expand_left

    ; 比较左右相邻元素，先纳入较大的一侧
    mov     eax, dword [rdi + rcx*4 - 4]
    mov     r8d, dword [rdi + r9*4 + 4]
    cmp     eax, r8d
    jge     .expand_left

.expand_right:
    inc     r9d
    mov     eax, dword [rdi + r9*4]
    jmp     .update_mn

.expand_left:
    dec     ecx
    mov     eax, dword [rdi + rcx*4]

.update_mn:
    cmp     eax, r10d
    jge     .mn_ok
    mov     r10d, eax
.mn_ok:
    mov     eax, r9d
    sub     eax, ecx
    inc     eax
    imul    eax, r10d
    cmp     eax, r11d
    jle     .loop
    mov     r11d, eax
    jmp     .loop

.done:
    mov     eax, r11d
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
