; LeetCode 3380. Maximum Area Rectangle With Point Constraints I
; int maxRectangleArea(int **points, int pointsSize, int *pointsColSize)
; 枚举两个点作为矩形的对角顶点，检查四个角是否都在点集中，
; 且矩形内部与边界上恰好只有这四个点，取最大面积。
;
; System V AMD64 ABI: rdi = points, esi = pointsSize

default rel

section .text
global maxRectangleArea
maxRectangleArea:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 48
    mov     r12d, esi                   ; n
    mov     qword [rsp + 24], -1        ; best = -1
    xor     ebx, ebx                    ; i = 0
.outer:
    mov     eax, r12d
    dec     eax
    cmp     ebx, eax
    jge     .done
    mov     r8, qword [rdi + rbx * 8]   ; points[i]
    lea     ebp, [rbx + 1]              ; j = i + 1
.inner:
    cmp     ebp, r12d
    jge     .next_i
    mov     r9, qword [rdi + rbp * 8]   ; points[j]
    ; x1 = min(xi, xj), x2 = max(xi, xj)
    mov     eax, dword [r8]
    mov     ecx, dword [r9]
    cmp     eax, ecx
    je      .next_j
    jge     .x_rev
    mov     r14d, eax
    mov     r15d, ecx
    jmp     .x_ok
.x_rev:
    mov     r14d, ecx
    mov     r15d, eax
.x_ok:
    ; y1 = min(yi, yj), y2 = max(yi, yj)
    mov     eax, dword [r8 + 4]
    mov     ecx, dword [r9 + 4]
    cmp     eax, ecx
    je      .next_j
    jge     .y_rev
    mov     dword [rsp + 4], eax        ; y1
    mov     dword [rsp + 8], ecx        ; y2
    jmp     .y_ok
.y_rev:
    mov     dword [rsp + 4], ecx
    mov     dword [rsp + 8], eax
.y_ok:
    mov     dword [rsp + 12], 0         ; 落在闭矩形内的点数
    mov     dword [rsp + 16], 0         ; 四个角是否存在（位标记）
    xor     r13d, r13d                  ; k = 0
.scan:
    cmp     r13d, r12d
    jge     .scan_done
    mov     r10, qword [rdi + r13 * 8]
    mov     eax, dword [r10]            ; xk
    cmp     eax, r14d
    jl      .scan_next
    cmp     eax, r15d
    jg      .scan_next
    mov     ecx, dword [r10 + 4]        ; yk
    cmp     ecx, dword [rsp + 4]
    jl      .scan_next
    cmp     ecx, dword [rsp + 8]
    jg      .scan_next
    inc     dword [rsp + 12]
    cmp     eax, r14d
    jne     .chk_x2
    cmp     ecx, dword [rsp + 4]
    jne     .f1b
    or      dword [rsp + 16], 1
.f1b:
    cmp     ecx, dword [rsp + 8]
    jne     .scan_next
    or      dword [rsp + 16], 2
    jmp     .scan_next
.chk_x2:
    cmp     eax, r15d
    jne     .scan_next
    cmp     ecx, dword [rsp + 4]
    jne     .f2b
    or      dword [rsp + 16], 4
.f2b:
    cmp     ecx, dword [rsp + 8]
    jne     .scan_next
    or      dword [rsp + 16], 8
.scan_next:
    inc     r13d
    jmp     .scan
.scan_done:
    cmp     dword [rsp + 12], 4
    jne     .next_j
    cmp     dword [rsp + 16], 15
    jne     .next_j
    mov     eax, r15d
    sub     eax, r14d
    mov     ecx, dword [rsp + 8]
    sub     ecx, dword [rsp + 4]
    movsxd  rax, eax
    movsxd  rcx, ecx
    imul    rax, rcx
    cmp     rax, qword [rsp + 24]
    jle     .next_j
    mov     qword [rsp + 24], rax
.next_j:
    inc     ebp
    jmp     .inner
.next_i:
    inc     ebx
    jmp     .outer
.done:
    mov     rax, qword [rsp + 24]
    add     rsp, 48
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
