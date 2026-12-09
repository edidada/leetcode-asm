; LeetCode 3689. Maximum Total Subarray Value I
; long long maxTotalValue(int *nums, int numsSize, int k)
; 整个数组的 (max - min) 不小于任何子数组的极差，且同一子数组允许重复选取，
; 因此答案 = (全局最大 - 全局最小) * k。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize, edx = k

default rel

section .text
global maxTotalValue
maxTotalValue:
    movsxd  rax, dword [rdi]        ; max
    mov     r8d, eax
    mov     r9d, eax                ; min
    xor     ecx, ecx
.loop:
    inc     ecx
    cmp     ecx, esi
    jge     .done
    movsxd  rax, dword [rdi + rcx*4]
    cmp     rax, r8
    jle     .no_max
    mov     r8, rax
.no_max:
    cmp     rax, r9
    jge     .next
    mov     r9, rax
.next:
    jmp     .loop
.done:
    mov     rax, r8
    sub     rax, r9
    movsxd  rdx, edx
    imul    rax, rdx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
