; LeetCode 56. Merge Intervals
; int *mergeIntervals(int **intervals, int n, int *returnSize)
; 插入排序 + 顺序合并，返回扁平 [l0, r0, l1, r1, ...]。
;
; System V AMD64 ABI: rdi = intervals, esi = n, rdx = returnSize

default rel

section .bss
align 4
mi_start:
    resd 10000
mi_end:
    resd 10000
mi_res:
    resd 20000

section .text
global mergeIntervals
mergeIntervals:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15
    mov     r12, rdx
    lea     r13, [rel mi_start]
    lea     r14, [rel mi_end]
    xor     ecx, ecx
.copy:
    cmp     ecx, esi
    jge     .sort
    mov     rax, qword [rdi + rcx * 8]
    mov     r15d, dword [rax]
    mov     dword [r13 + rcx * 4], r15d
    mov     r15d, dword [rax + 4]
    mov     dword [r14 + rcx * 4], r15d
    inc     ecx
    jmp     .copy
.sort:
    mov     ecx, 1
.si:
    cmp     ecx, esi
    jge     .merge
    mov     ebx, dword [r13 + rcx * 4]
    mov     r15d, dword [r14 + rcx * 4]
    mov     edx, ecx
    dec     edx
.sj:
    cmp     edx, 0
    jl      .place
    cmp     dword [r13 + rdx * 4], ebx
    jle     .place
    mov     eax, dword [r13 + rdx * 4]
    mov     dword [r13 + rdx * 4 + 4], eax
    mov     eax, dword [r14 + rdx * 4]
    mov     dword [r14 + rdx * 4 + 4], eax
    dec     edx
    jmp     .sj
.place:
    inc     edx
    mov     dword [r13 + rdx * 4], ebx
    mov     dword [r14 + rdx * 4], r15d
    inc     ecx
    jmp     .si
.merge:
    test    esi, esi
    jz      .empty
    lea     r8, [rel mi_res]
    mov     r9d, dword [r13]
    mov     r10d, dword [r14]
    mov     r11d, 1
    mov     ecx, 1
.mi:
    cmp     ecx, esi
    jge     .flush
    mov     eax, dword [r13 + rcx * 4]
    cmp     eax, r10d
    jg      .flush_one
    mov     edx, dword [r14 + rcx * 4]
    cmp     edx, r10d
    jle     .mi_next
    mov     r10d, edx
.mi_next:
    inc     ecx
    jmp     .mi
.flush_one:
    mov     dword [r8 + r11 * 4 - 4], r9d
    mov     dword [r8 + r11 * 4], r10d
    add     r11d, 2
    mov     r9d, eax
    mov     r10d, dword [r14 + rcx * 4]
    inc     ecx
    jmp     .mi
.flush:
    mov     dword [r8 + r11 * 4 - 4], r9d
    mov     dword [r8 + r11 * 4], r10d
    mov     eax, r11d
    inc     eax
    shr     eax, 1
    mov     dword [r12], eax
    mov     rax, r8
    jmp     .out
.empty:
    mov     dword [r12], 0
    xor     eax, eax
.out:
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
