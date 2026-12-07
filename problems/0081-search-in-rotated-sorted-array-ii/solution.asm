; LeetCode 81. Search in Rotated Sorted Array II
; int search2(int *nums, int numsSize, int target)
; 二分 + 重复值收缩。
;
; System V AMD64 ABI: rdi = nums, esi = n, edx = target

default rel

section .text
global search2
search2:
    xor     r8d, r8d
    mov     r9d, esi
    dec     r9d
.loop:
    cmp     r8d, r9d
    jg      .no
    mov     eax, r8d
    add     eax, r9d
    shr     eax, 1
    mov     ecx, dword [rdi + rax * 4]
    cmp     ecx, edx
    je      .yes
    mov     r10d, dword [rdi + r8 * 4]
    cmp     r10d, ecx
    je      .shrink_lo
    mov     r10d, dword [rdi + r9 * 4]
    cmp     r10d, ecx
    je      .shrink_hi
    mov     r10d, dword [rdi + r8 * 4]
    cmp     r10d, ecx
    jg      .right_sorted
    cmp     edx, r10d
    jl      .go_right
    cmp     edx, ecx
    jge     .go_right
    mov     r9d, eax
    dec     r9d
    jmp     .loop
.right_sorted:
    cmp     edx, ecx
    jle     .go_left
    mov     r10d, dword [rdi + r9 * 4]
    cmp     edx, r10d
    jg      .go_left
.go_right:
    mov     r8d, eax
    inc     r8d
    jmp     .loop
.go_left:
    mov     r9d, eax
    dec     r9d
    jmp     .loop
.shrink_lo:
    inc     r8d
    jmp     .loop
.shrink_hi:
    dec     r9d
    jmp     .loop
.yes:
    mov     eax, 1
    ret
.no:
    xor     eax, eax
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
