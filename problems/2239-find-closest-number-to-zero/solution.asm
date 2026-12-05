; LeetCode 2239. Find Closest Number to Zero
; int findClosestNumber(int *nums, int numsSize)
; 找绝对值最小的数；绝对值相同时取较大的数（正数优先）。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize, 返回值 eax

default rel

section .text
global findClosestNumber
findClosestNumber:
    mov     eax, dword [rdi]        ; best = nums[0]
    mov     ecx, 1

.loop:
    cmp     ecx, esi
    jge     .done
    mov     edx, dword [rdi + rcx*4]

    mov     r8d, eax                ; |best|
    test    r8d, r8d
    jns     .best_abs_ok
    neg     r8d
.best_abs_ok:
    mov     r9d, edx                ; |x|
    test    r9d, r9d
    jns     .x_abs_ok
    neg     r9d
.x_abs_ok:
    cmp     r9d, r8d
    jl      .take
    jg      .next
    cmp     edx, eax                ; 绝对值相同，取较大值
    jle     .next
.take:
    mov     eax, edx
.next:
    inc     ecx
    jmp     .loop

.done:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
