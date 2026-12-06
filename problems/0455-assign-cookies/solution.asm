; LeetCode 455. Assign Cookies
; int findContentChildren(int *g, int gSize, int *s, int sSize)
; 两个数组升序排序后双指针贪心匹配，能满足就同时前进。
;
; System V AMD64 ABI

default rel

section .text
global findContentChildren
findContentChildren:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15
    mov     rbx, rdi
    mov     r12d, esi
    mov     r13, rdx
    mov     r14d, ecx
    mov     rdi, rbx
    mov     esi, r12d
    call    sort_int
    mov     rdi, r13
    mov     esi, r14d
    call    sort_int
    xor     r8d, r8d
    xor     r9d, r9d
    xor     eax, eax
.loop:
    cmp     r8d, r12d
    jge     .done
    cmp     r9d, r14d
    jge     .done
    mov     ecx, dword [rbx + r8 * 4]
    mov     edx, dword [r13 + r9 * 4]
    cmp     edx, ecx
    jl      .next_j
    inc     eax
    inc     r8d
    inc     r9d
    jmp     .loop
.next_j:
    inc     r9d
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
