; LeetCode 41. First Missing Positive
; int firstMissingPositive(int *nums, int numsSize)
; 先做“值归位”的原地交换，再线性扫描第一个不满足 nums[i] == i + 1 的位置。
;
; System V AMD64 ABI

default rel

section .text
global firstMissingPositive
firstMissingPositive:
    xor     ecx, ecx
.loop:
    cmp     ecx, esi
    jge     .scan_setup
    mov     eax, dword [rdi + rcx * 4]
    cmp     eax, 1
    jl      .next
    cmp     eax, esi
    jg      .next
    mov     r8d, eax
    dec     r8d
    mov     r9d, dword [rdi + r8 * 4]
    cmp     r9d, eax
    je      .next
    mov     dword [rdi + r8 * 4], eax
    mov     dword [rdi + rcx * 4], r9d
    jmp     .loop
.next:
    inc     ecx
    jmp     .loop
.scan_setup:
    xor     ecx, ecx
.scan:
    cmp     ecx, esi
    jge     .full
    mov     r8d, ecx
    inc     r8d
    mov     eax, dword [rdi + rcx * 4]
    cmp     eax, r8d
    jne     .found
    inc     ecx
    jmp     .scan
.found:
    mov     eax, ecx
    inc     eax
    ret
.full:
    mov     eax, esi
    inc     eax
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
