; LeetCode 162. Find Peak Element
; int findPeakElement(int *nums, int numsSize)
; 二分逼近峰点。
;
; System V AMD64 ABI: rdi = nums, esi = n

default rel

section .text
global findPeakElement
findPeakElement:
    xor     r8d, r8d
    mov     r9d, esi
    dec     r9d
.loop:
    cmp     r8d, r9d
    jge     .done
    mov     eax, r8d
    add     eax, r9d
    shr     eax, 1
    mov     edx, eax
    inc     edx
    mov     ecx, dword [rdi + rax * 4]
    cmp     ecx, dword [rdi + rdx * 4]
    jge     .go_left
    mov     r8d, eax
    inc     r8d
    jmp     .loop
.go_left:
    mov     r9d, eax
    jmp     .loop
.done:
    mov     eax, r8d
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
