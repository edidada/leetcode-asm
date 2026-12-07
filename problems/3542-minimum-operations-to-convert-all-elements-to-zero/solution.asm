; LeetCode 3542. Minimum Operations to Convert All Elements to Zero
; int minimumOperations(int *nums, int numsSize)
; 维护一个单调不减的“层”栈：遇到更小的值弹栈，遇到与栈顶相同的值无需新操作，
; 遇到更大的值或空栈则需要一次新操作。0 会清空栈。
;
; System V AMD64 ABI

default rel

section .bss
align 4
mo_stack:
    resd 100002

section .text
global minimumOperations
minimumOperations:
    lea     r8, [rel mo_stack]
    xor     eax, eax
    xor     r9d, r9d
    xor     ecx, ecx
.loop:
    cmp     ecx, esi
    jge     .done
    mov     edx, dword [rdi + rcx * 4]
    cmp     edx, 0
    jne     .pop_loop
    xor     r9d, r9d
    jmp     .next
.pop_loop:
    test    r9d, r9d
    jz      .push
    mov     r10d, dword [r8 + r9 * 4 - 4]
    cmp     r10d, edx
    jl      .push
    je      .next
    dec     r9d
    jmp     .pop_loop
.push:
    mov     dword [r8 + r9 * 4], edx
    inc     r9d
    inc     eax
.next:
    inc     ecx
    jmp     .loop
.done:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
