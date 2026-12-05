; LeetCode 724. Find Pivot Index
; int pivotIndex(int *nums, int numsSize)
; 先求总和，再从左向右维护左侧和。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize, 返回值 eax

default rel

section .text
global pivotIndex
pivotIndex:
    xor     eax, eax                ; total
    xor     ecx, ecx

.sum:
    cmp     ecx, esi
    jge     .scan_start
    add     eax, dword [rdi + rcx*4]
    inc     ecx
    jmp     .sum

.scan_start:
    xor     ecx, ecx
    xor     edx, edx                ; left sum

.loop:
    cmp     ecx, esi
    jge     .not_found
    mov     r8d, eax
    sub     r8d, edx
    sub     r8d, dword [rdi + rcx*4] ; right sum
    cmp     edx, r8d
    je      .found
    add     edx, dword [rdi + rcx*4]
    inc     ecx
    jmp     .loop

.found:
    mov     eax, ecx
    ret

.not_found:
    mov     eax, -1
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
