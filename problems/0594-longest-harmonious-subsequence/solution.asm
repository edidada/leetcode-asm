; LeetCode 594. Longest Harmonious Subsequence
; int findLHS(int *nums, int numsSize)
; 升序排序后统计每段相同值的长度，相邻两段值差为 1 时其长度和即为候选答案。
;
; System V AMD64 ABI

default rel

section .text
global findLHS
findLHS:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15
    mov     rbx, rdi
    mov     r12d, esi
    mov     rdi, rbx
    mov     esi, r12d
    call    sort_int
    xor     eax, eax
    mov     r8d, 0x7fffffff
    xor     r9d, r9d
    xor     ecx, ecx
.loop:
    cmp     ecx, r12d
    jge     .done
    mov     edx, dword [rbx + rcx * 4]
    mov     r10d, ecx
.run:
    cmp     r10d, r12d
    jge     .run_done
    cmp     edx, dword [rbx + r10 * 4]
    jne     .run_done
    inc     r10d
    jmp     .run
.run_done:
    mov     r11d, r10d
    sub     r11d, ecx
    cmp     r8d, 0x7fffffff
    je      .no_prev
    mov     r13d, r8d
    inc     r13d
    cmp     r13d, edx
    jne     .no_prev
    mov     r14d, r9d
    add     r14d, r11d
    cmp     r14d, eax
    jle     .no_prev
    mov     eax, r14d
.no_prev:
    mov     r8d, edx
    mov     r9d, r11d
    mov     ecx, r10d
    jmp     .loop
.done:
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

sort_int:
    mov     ecx, 1
.outer:
    cmp     ecx, esi
    jge     .done
    mov     eax, dword [rdi + rcx * 4]
    mov     edx, ecx
    dec     edx
.inner:
    cmp     edx, 0
    jl      .place
    mov     r8d, dword [rdi + rdx * 4]
    cmp     r8d, eax
    jle     .place
    mov     dword [rdi + rdx * 4 + 4], r8d
    dec     edx
    jmp     .inner
.place:
    mov     r9d, edx
    inc     r9d
    mov     dword [rdi + r9 * 4], eax
    inc     ecx
    jmp     .outer
.done:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
