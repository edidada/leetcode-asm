; LeetCode 1800. Maximum Ascending Subarray Sum
; int maxAscendingSum(int *nums, int numsSize)
; 顺序扫描，累加严格递增的连续段，同时记录最大和。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize, 返回值 eax

default rel

section .text
global maxAscendingSum
maxAscendingSum:
    mov     eax, dword [rdi]        ; 当前最大和
    mov     edx, eax                ; 当前递增段的和
    mov     ecx, 1                  ; 下标

.loop:
    cmp     ecx, esi
    jge     .done
    mov     r8d, dword [rdi + rcx*4]
    cmp     r8d, dword [rdi + rcx*4 - 4]
    jle     .restart
    add     edx, r8d
    cmp     edx, r8d
    jge     .compare

.restart:
    mov     edx, r8d

.compare:
    cmp     edx, eax
    jle     .next
    mov     eax, edx

.next:
    inc     ecx
    jmp     .loop

.done:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
