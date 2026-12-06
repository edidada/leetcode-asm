; LeetCode 3523. Make Array Non-decreasing
; int maxLength(int *nums, int numsSize)
; 贪心分块：维护当前块最大值，元素不小于它时另起一块，否则并入当前块，块数即答案。
;
; System V AMD64 ABI

default rel

section .text
global maxLength
maxLength:
    test    esi, esi
    jle     .zero
    mov     eax, dword [rdi]
    mov     ecx, 1
    mov     edx, 1
.loop:
    cmp     edx, esi
    jge     .done
    mov     r8d, dword [rdi + rdx * 4]
    cmp     r8d, eax
    jl      .next
    mov     eax, r8d
    inc     ecx
.next:
    inc     edx
    jmp     .loop
.done:
    mov     eax, ecx
    ret
.zero:
    xor     eax, eax
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
