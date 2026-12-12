; LeetCode 4056. Number of Intersecting Interval Pairs I
; int countIntersectingIntervals(int **intervals, int intervalsSize, int *intervalsColSize)
; 闭区间相交判定：s1 <= e2 且 s2 <= e1，枚举所有 i < j。
;
; System V AMD64 ABI: rdi = intervals, esi = n, rdx = colSize

default rel

section .text
global countIntersectingIntervals
countIntersectingIntervals:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15

    mov     r12, rdi                ; intervals
    mov     r13d, esi               ; n
    xor     r14d, r14d              ; 答案
    xor     ecx, ecx                ; i
.outer:
    cmp     ecx, r13d
    jge     .done
    movsxd  rax, ecx
    mov     r15, [r12 + rax*8]      ; [s1, e1]
    mov     r8d, [r15]              ; s1
    mov     r9d, [r15 + 4]          ; e1
    lea     ebx, [rcx + 1]          ; j
.inner:
    cmp     ebx, r13d
    jge     .outernext
    movsxd  rax, ebx
    mov     rbp, [r12 + rax*8]      ; [s2, e2]
    mov     r10d, [rbp]             ; s2
    mov     r11d, [rbp + 4]         ; e2
    cmp     r8d, r11d
    jg      .innernext              ; s1 > e2 不相交
    cmp     r10d, r9d
    jg      .innernext              ; s2 > e1 不相交
    inc     r14d
.innernext:
    inc     ebx
    jmp     .inner
.outernext:
    inc     ecx
    jmp     .outer
.done:
    mov     eax, r14d
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits