; LeetCode 238. Product of Array Except Self
; int *productExceptSelf(int *nums, int numsSize, int *returnSize)
; 先在输出数组里存前缀积，再从右往左乘上后缀积，不使用除法。
;
; System V AMD64 ABI

default rel

section .bss
align 4
pe_out:
    resd 100001

section .text
global productExceptSelf
productExceptSelf:
    mov     r9, rdx
    mov     dword [r9], esi
    lea     r8, [rel pe_out]
    mov     eax, 1
    xor     ecx, ecx
.prefix:
    cmp     ecx, esi
    jge     .prefix_done
    mov     dword [r8 + rcx * 4], eax
    imul    eax, dword [rdi + rcx * 4]
    inc     ecx
    jmp     .prefix
.prefix_done:
    mov     eax, 1
    mov     ecx, esi
    dec     ecx
.suffix:
    cmp     ecx, 0
    jl      .done
    mov     edx, dword [r8 + rcx * 4]
    imul    edx, eax
    mov     dword [r8 + rcx * 4], edx
    imul    eax, dword [rdi + rcx * 4]
    dec     ecx
    jmp     .suffix
.done:
    mov     rax, r8
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
