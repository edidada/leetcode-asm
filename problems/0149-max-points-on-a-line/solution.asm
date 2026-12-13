; LeetCode 149. Max Points on a Line
; int maxPoints(int **points, int pointsSize, int *pointsColSize)
;
; O(n^3)：枚举基准点对 (i,j) 求方向，再对每个 k 用叉积判定是否共线。

default rel

section .text

global maxPoints
maxPoints:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    mov     r14, rdi
    mov     r13d, esi
    cmp     r13d, 2
    jg      .go
    mov     eax, r13d
    jmp     .ret
.go:
    mov     r12d, 2
    xor     ebx, ebx
.oi:
    cmp     ebx, r13d
    jge     .done
    lea     eax, [rbx + 1]
    mov     ebp, eax
.oj:
    cmp     ebp, r13d
    jge     .oin
    mov     rax, [r14 + rbx*8]
    mov     ecx, [rax]
    mov     edx, [rax + 4]
    mov     rsi, [r14 + rbp*8]
    mov     r8d, [rsi]
    mov     r9d, [rsi + 4]
    sub     r8d, ecx
    sub     r9d, edx
    sub     rsp, 32
    mov     [rsp], ecx
    mov     [rsp + 4], edx
    mov     [rsp + 8], r8d
    mov     [rsp + 12], r9d
    mov     r10d, 2
    xor     r11d, r11d
.oki:
    cmp     r11d, r13d
    jge     .okid
    cmp     r11d, ebx
    je      .okn
    cmp     r11d, ebp
    je      .okn
    mov     rax, [r14 + r11*8]
    mov     ecx, [rax]
    sub     ecx, [rsp]
    imul    ecx, [rsp + 12]
    mov     edx, [rax + 4]
    sub     edx, [rsp + 4]
    imul    edx, [rsp + 8]
    cmp     ecx, edx
    jne     .okn
    inc     r10d
.okn:
    inc     r11d
    jmp     .oki
.okid:
    add     rsp, 32
    cmp     r10d, r12d
    jle     .ojn
    mov     r12d, r10d
.ojn:
    inc     ebp
    jmp     .oj
.oin:
    inc     ebx
    jmp     .oi
.done:
    mov     eax, r12d
.ret:
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits