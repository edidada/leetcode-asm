; LeetCode 3588. Find Maximum Area of a Triangle
; long long maxArea(int **coords, int coordsSize, int *coordsColSize)
; 枚举所有三元组，用叉积求三角形面积的两倍：
;   2*area = |(xj-xi)*(yk-yi) - (xk-xi)*(yj-yi)|
; 取最大值；若不存在非零面积的三角形则返回 -1。
;
; System V AMD64 ABI: rdi = coords, esi = coordsSize, rdx = coordsColSize

default rel

section .text
global maxArea
maxArea:
    push    rbp
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 56

    mov     r12, rdi                 ; coords
    mov     r13d, esi                ; n
    xor     ebp, ebp                 ; 最大面积 * 2

    xor     ebx, ebx                 ; i
.i_loop:
    cmp     ebx, r13d
    jge     .done

    mov     rax, qword [r12 + rbx*8]
    movsxd  rdx, dword [rax]
    mov     qword [rsp + 0], rdx     ; xi
    movsxd  rdx, dword [rax + 4]
    mov     qword [rsp + 8], rdx     ; yi

    lea     r14d, [rbx + 1]          ; j
.j_loop:
    cmp     r14d, r13d
    jge     .next_i

    mov     rax, qword [r12 + r14*8]
    movsxd  rdx, dword [rax]
    mov     qword [rsp + 16], rdx    ; xj
    movsxd  rcx, dword [rax + 4]
    mov     qword [rsp + 24], rcx    ; yj

    sub     rdx, qword [rsp + 0]
    mov     qword [rsp + 32], rdx    ; dxj
    sub     rcx, qword [rsp + 8]
    mov     qword [rsp + 40], rcx    ; dyj

    lea     r15d, [r14 + 1]          ; k
.k_loop:
    cmp     r15d, r13d
    jge     .next_j

    mov     rax, qword [r12 + r15*8]
    movsxd  rdx, dword [rax]         ; xk
    movsxd  rcx, dword [rax + 4]     ; yk

    mov     r8, qword [rsp + 32]
    mov     r9, rcx
    sub     r9, qword [rsp + 8]
    imul    r8, r9                   ; dxj * (yk - yi)

    mov     r9, rdx
    sub     r9, qword [rsp + 0]
    imul    r9, qword [rsp + 40]     ; (xk - xi) * dyj
    sub     r8, r9

    test    r8, r8
    jns     .abs_done
    neg     r8
.abs_done:
    cmp     r8, rbp
    jle     .next_k
    mov     rbp, r8

.next_k:
    inc     r15d
    jmp     .k_loop
.next_j:
    inc     r14d
    jmp     .j_loop
.next_i:
    inc     ebx
    jmp     .i_loop

.done:
    mov     rax, rbp
    test    rax, rax
    jg      .ret
    mov     rax, -1
.ret:
    add     rsp, 56
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    pop     rbp
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
