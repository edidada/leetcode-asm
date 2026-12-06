; LeetCode 2670. Find the Distinct Difference Array
; int *distinctDifferenceArray(int *nums, int numsSize, int *returnSize)
; 对每个下标分别统计前缀与后缀的不同元素个数，两者相减得到答案。
;
; System V AMD64 ABI

default rel

section .bss
align 4
dd_res:
    resd 128
dd_len:
    resd 128
dd_pre:
    resd 128
dd_suf:
    resd 128

section .text
global distinctDifferenceArray
distinctDifferenceArray:
    push    rbx
    push    rbp
    push    r12
    push    r13
    lea     rbx, [rel dd_len]
    lea     rbp, [rel dd_pre]
    lea     r12, [rel dd_suf]
    lea     r13, [rel dd_res]
    mov     dword [rdx], esi
    xor     ecx, ecx
.clear:
    cmp     ecx, 128
    jge     .outer_setup
    mov     dword [rbx + rcx * 4], 0
    inc     ecx
    jmp     .clear
.outer_setup:
    xor     ecx, ecx
.outer:
    cmp     ecx, esi
    jge     .done
    mov     r8d, ecx
    inc     r8d
    xor     eax, eax
.pre:
    cmp     eax, r8d
    jge     .pre_done
    mov     r9d, dword [rdi + rax * 4]
    inc     dword [rbx + r9 * 4]
    inc     eax
    jmp     .pre
.pre_done:
    xor     eax, eax
    xor     r9d, r9d
.cnt_pre:
    cmp     eax, 128
    jge     .pre_count_done
    cmp     dword [rbx + rax * 4], 0
    je      .cp_next
    inc     r9d
.cp_next:
    inc     eax
    jmp     .cnt_pre
.pre_count_done:
    mov     dword [rbp + rcx * 4], r9d
    xor     eax, eax
.pre_clear:
    cmp     eax, 128
    jge     .suf_setup
    mov     dword [rbx + rax * 4], 0
    inc     eax
    jmp     .pre_clear
.suf_setup:
    mov     eax, r8d
.suf:
    cmp     eax, esi
    jge     .suf_done
    mov     r9d, dword [rdi + rax * 4]
    inc     dword [rbx + r9 * 4]
    inc     eax
    jmp     .suf
.suf_done:
    xor     eax, eax
    xor     r9d, r9d
.cnt_suf:
    cmp     eax, 128
    jge     .suf_count_done
    cmp     dword [rbx + rax * 4], 0
    je      .cs_next
    inc     r9d
.cs_next:
    inc     eax
    jmp     .cnt_suf
.suf_count_done:
    mov     dword [r12 + rcx * 4], r9d
    xor     eax, eax
.suf_clear:
    cmp     eax, 128
    jge     .combine
    mov     dword [rbx + rax * 4], 0
    inc     eax
    jmp     .suf_clear
.combine:
    mov     eax, dword [rbp + rcx * 4]
    sub     eax, r9d
    mov     dword [r13 + rcx * 4], eax
    inc     ecx
    jmp     .outer
.done:
    mov     rax, r13
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
