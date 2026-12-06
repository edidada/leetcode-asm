; LeetCode 1089. Duplicate Zeros
; void duplicateZeros(int *arr, int arrSize)
; 先统计零的个数得到虚拟写指针，再从后往前搬运，遇到零就额外补一个零并跳过越界写。
;
; System V AMD64 ABI

default rel

section .text
global duplicateZeros
duplicateZeros:
    xor     eax, eax
    xor     ecx, ecx
.zcnt:
    cmp     ecx, esi
    jge     .z_done
    cmp     dword [rdi + rcx * 4], 0
    jne     .z_next
    inc     eax
.z_next:
    inc     ecx
    jmp     .zcnt
.z_done:
    mov     r8d, esi
    dec     r8d
    add     r8d, eax
    mov     ecx, esi
    dec     ecx
.loop:
    cmp     ecx, 0
    jl      .done
    mov     r9d, dword [rdi + rcx * 4]
    cmp     r8d, esi
    jge     .no_write
    mov     dword [rdi + r8 * 4], r9d
.no_write:
    dec     r8d
    test    r9d, r9d
    jnz     .next_i
    cmp     r8d, esi
    jge     .skip_zero
    mov     dword [rdi + r8 * 4], 0
.skip_zero:
    dec     r8d
.next_i:
    dec     ecx
    jmp     .loop
.done:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
