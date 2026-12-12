; LeetCode 3736. Minimum Moves to Equal Array Elements III
; int minMoves(int* nums, int numsSize)
;
default rel

section .text
global minMoves
minMoves:
    mov     ecx, [rdi]
    xor     edx, edx
.mx:
    cmp     edx, esi
    jge     .mxd
    movsxd  rax, edx
    mov     eax, [rdi + rax*4]
    cmp     eax, ecx
    jle     .n
    mov     ecx, eax
.n:
    inc     edx
    jmp     .mx
.mxd:
    xor     r8d, r8d
    xor     edx, edx
.sm:
    cmp     edx, esi
    jge     .smd
    movsxd  rax, edx
    mov     eax, [rdi + rax*4]
    mov     r9d, ecx
    sub     r9d, eax
    add     r8d, r9d
    inc     edx
    jmp     .sm
.smd:
    mov     eax, r8d
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
