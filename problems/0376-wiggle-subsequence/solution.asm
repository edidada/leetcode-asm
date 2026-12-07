; LeetCode 376. Wiggle Subsequence
; int wiggleMaxLength(int *nums, int numsSize)
; 贪心双计数。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize

default rel

section .text
global wiggleMaxLength
wiggleMaxLength:
    xor     eax, eax
    test    esi, esi
    jz      .ret
    mov     eax, 1              ; up
    mov     ecx, 1              ; down
    mov     edx, 1              ; i
.loop:
    cmp     edx, esi
    jge     .done
    mov     r8d, dword [rdi + rdx*4]
    mov     r9d, dword [rdi + rdx*4 - 4]
    cmp     r8d, r9d
    je      .next
    jl      .less
    mov     r10d, ecx
    inc     r10d
    cmp     r10d, eax
    jle     .next
    mov     eax, r10d
    jmp     .next
.less:
    mov     r10d, eax
    inc     r10d
    cmp     r10d, ecx
    jle     .next
    mov     ecx, r10d
.next:
    inc     edx
    jmp     .loop
.done:
    cmp     eax, ecx
    jge     .ret
    mov     eax, ecx
.ret:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
