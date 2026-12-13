; LeetCode 455. Assign Cookies
; int findContentChildren(int *g, int gSize, int *s, int sSize)
;
; 两个数组各自升序排序，然后双指针贪心匹配。

default rel

section .text

extern qsort

global findContentChildren
findContentChildren:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    mov     r12, rdi
    mov     r13d, esi
    mov     r14, rdx
    mov     r15d, ecx
    test    r13d, r13d
    jle     .zero
    test    r15d, r15d
    jle     .zero
    mov     rdi, r12
    mov     esi, r13d
    mov     edx, 4
    lea     rcx, [cmp455]
    call    qsort wrt ..plt
    mov     rdi, r14
    mov     esi, r15d
    mov     edx, 4
    lea     rcx, [cmp455]
    call    qsort wrt ..plt
    xor     ebx, ebx
    xor     ebp, ebp
    xor     r10d, r10d
.loop:
    cmp     ebx, r13d
    jge     .done
    cmp     ebp, r15d
    jge     .done
    mov     eax, [r12 + rbx*4]
    cmp     eax, [r14 + rbp*4]
    jg      .advj
    inc     r10d
    inc     ebx
    inc     ebp
    jmp     .loop
.advj:
    inc     ebp
    jmp     .loop
.done:
    mov     eax, r10d
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret
.zero:
    xor     eax, eax
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

cmp455:
    mov     eax, [rdi]
    cmp     eax, [rsi]
    jl      .l
    jg      .gt
    xor     eax, eax
    ret
.l:
    mov     eax, -1
    ret
.gt:
    mov     eax, 1
    ret
