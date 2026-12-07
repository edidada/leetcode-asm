; LeetCode 334. Increasing Triplet Subsequence
; int increasingTriplet(int *nums, int n)
; 维护两个最小值。
;
; System V AMD64 ABI: rdi = nums, esi = n

default rel

section .text
global increasingTriplet
increasingTriplet:
    mov     r8d, 2147483647
    mov     r9d, 2147483647
    xor     ecx, ecx
.loop:
    cmp     ecx, esi
    jge     .no
    mov     eax, dword [rdi + rcx * 4]
    cmp     eax, r8d
    jle     .set_first
    cmp     eax, r9d
    jle     .set_second
    mov     eax, 1
    ret
.set_first:
    mov     r8d, eax
    jmp     .next
.set_second:
    mov     r9d, eax
.next:
    inc     ecx
    jmp     .loop
.no:
    xor     eax, eax
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
