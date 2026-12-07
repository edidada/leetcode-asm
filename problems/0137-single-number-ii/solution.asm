; LeetCode 137. Single Number II
; int singleNumber2(int *nums, int numsSize)
; 逐位计数取模 3。
;
; System V AMD64 ABI: rdi = nums, esi = n

default rel

section .bss
align 4
sn_bits:
    resd 32

section .text
global singleNumber2
singleNumber2:
    lea     r8, [rel sn_bits]
    xor     ecx, ecx
.zero:
    cmp     ecx, 32
    jge     .count_setup
    mov     dword [r8 + rcx * 4], 0
    inc     ecx
    jmp     .zero
.count_setup:
    xor     ecx, ecx
.number:
    cmp     ecx, esi
    jge     .build
    mov     edx, dword [rdi + rcx * 4]
    xor     r9d, r9d
.bit:
    cmp     r9d, 32
    jge     .next_num
    bt      edx, r9d
    jnc     .bit_next
    inc     dword [r8 + r9 * 4]
.bit_next:
    inc     r9d
    jmp     .bit
.next_num:
    inc     ecx
    jmp     .number
.build:
    xor     r10d, r10d
    xor     r9d, r9d
.res:
    cmp     r9d, 32
    jge     .done
    mov     eax, dword [r8 + r9 * 4]
    xor     edx, edx
    mov     ecx, 3
    div     ecx
    test    edx, edx
    jz      .res_next
    bts     r10d, r9d
.res_next:
    inc     r9d
    jmp     .res
.done:
    mov     eax, r10d
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
