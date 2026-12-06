; LeetCode 888. Fair Candy Swap
; int *fairCandySwap(int *aliceSizes, int aliceSizesSize, int *bobSizes, int bobSizesSize, int *returnSize)
; 两堆总和之差的一半就是需要交换的差值，枚举 alice 的每块糖在 bob 中线性查找对应值。
;
; System V AMD64 ABI

default rel

section .bss
align 4
fcs_res:
    resd 2

section .text
global fairCandySwap
fairCandySwap:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15
    mov     rbx, rdi
    mov     r12d, esi
    mov     r13, rdx
    mov     r14d, ecx
    mov     r15, r8
    xor     rax, rax
    xor     ecx, ecx
.sum_a:
    cmp     ecx, r12d
    jge     .sum_a_done
    movsxd  rdx, dword [rbx + rcx * 4]
    add     rax, rdx
    inc     ecx
    jmp     .sum_a
.sum_a_done:
    xor     r9, r9
    xor     ecx, ecx
.sum_b:
    cmp     ecx, r14d
    jge     .sum_b_done
    movsxd  rdx, dword [r13 + rcx * 4]
    add     r9, rdx
    inc     ecx
    jmp     .sum_b
.sum_b_done:
    sub     r9, rax
    sar     r9, 1
    xor     r8d, r8d
.outer:
    cmp     r8d, r12d
    jge     .none
    movsxd  rax, dword [rbx + r8 * 4]
    add     rax, r9
    xor     r10d, r10d
.inner:
    cmp     r10d, r14d
    jge     .next_a
    movsxd  r11, dword [r13 + r10 * 4]
    cmp     r11, rax
    je      .found
    inc     r10d
    jmp     .inner
.next_a:
    inc     r8d
    jmp     .outer
.found:
    lea     rcx, [rel fcs_res]
    movsxd  rdx, dword [rbx + r8 * 4]
    mov     dword [rcx], edx
    movsxd  rdx, dword [r13 + r10 * 4]
    mov     dword [rcx + 4], edx
    mov     dword [r15], 2
    mov     rax, rcx
    jmp     .out
.none:
    mov     dword [r15], 0
    lea     rax, [rel fcs_res]
.out:
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
