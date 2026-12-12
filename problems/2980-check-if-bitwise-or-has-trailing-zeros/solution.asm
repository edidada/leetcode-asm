; LeetCode 2980. Check if Bitwise OR Has Trailing Zeros
; bool hasTrailingZeros(int* nums, int numsSize)
;
default rel

section .text
global hasTrailingZeros
hasTrailingZeros:
    xor     eax, eax
    xor     ecx, ecx
.l:
    cmp     ecx, esi
    jge     .ld
    movsxd  rdx, ecx
    mov     edx, [rdi + rdx*4]
    test    edx, 1
    jnz     .nx
    inc     eax
.nx:
    inc     ecx
    jmp     .l
.ld:
    cmp     eax, 2
    jl      .f
    mov     eax, 1
    ret
.f:
    xor     eax, eax
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
