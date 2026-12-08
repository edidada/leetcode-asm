; LeetCode 3405. Count the Number of Arrays with K Matching Adjacent Elements
; int countGoodArrays(int n, int m, int k)
; 从 n-1 个相邻位置中选出 k 个“相等”的位置：C(n-1, k)；
; 第一项 m 种取值；其余 n-1-k 个位置都要求与前一项不同，各 m-1 种取值。
; 答案 = C(n-1, k) * m * (m-1)^(n-1-k) mod 1e9+7，
; 组合数用阶乘的乘法形式 + 费马小定理求逆元。
;
; System V AMD64 ABI: edi = n, esi = m, edx = k

default rel

section .text
global countGoodArrays
countGoodArrays:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 16
    mov     rbp, 1000000007
    mov     r12d, edi                   ; n
    mov     r13d, esi                   ; m
    mov     r14d, edx                   ; k
    mov     r15, r12
    dec     r15                         ; N = n - 1
    cmp     r14, r15
    jg      .zero
    mov     qword [rsp], 1              ; C = 1
    mov     rbx, 1
.c_loop:
    cmp     rbx, r14
    jg      .c_done
    mov     rax, r15
    sub     rax, r14
    add     rax, rbx                    ; N - K + i
    xor     edx, edx
    div     rbp
    mov     r9, rdx
    mov     rax, qword [rsp]
    imul    rax, r9
    xor     edx, edx
    div     rbp
    mov     qword [rsp], rdx
    mov     rax, rbx                    ; inv(i)
    xor     edx, edx
    div     rbp
    mov     rax, rdx
    mov     rcx, rbp
    sub     rcx, 2
    call    cg_pow
    mov     r9, rax
    mov     rax, qword [rsp]
    imul    rax, r9
    xor     edx, edx
    div     rbp
    mov     qword [rsp], rdx
    inc     rbx
    jmp     .c_loop
.c_done:
    mov     rax, qword [rsp]
    mov     r9, r13
    imul    rax, r9
    xor     edx, edx
    div     rbp
    mov     qword [rsp], rdx            ; C * m
    mov     rax, r13
    dec     rax                         ; m - 1
    xor     edx, edx
    div     rbp
    mov     rax, rdx
    mov     rcx, r15
    sub     rcx, r14                    ; N - K
    call    cg_pow
    mov     r9, rax
    mov     rax, qword [rsp]
    imul    rax, r9
    xor     edx, edx
    div     rbp
    mov     rax, rdx
    jmp     .out
.zero:
    xor     eax, eax
.out:
    add     rsp, 16
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

; rax = base，rcx = exp，rbp = 模数；返回 rax = base^exp mod p
cg_pow:
    mov     r8, 1                       ; result
    mov     r9, rax                     ; base
    mov     r10, rcx                    ; exp
.loop:
    test    r10, r10
    jz      .done
    test    r10, 1
    jz      .skip
    mov     rax, r8
    imul    rax, r9
    xor     edx, edx
    div     rbp
    mov     r8, rdx
.skip:
    mov     rax, r9
    imul    rax, r9
    xor     edx, edx
    div     rbp
    mov     r9, rdx
    shr     r10, 1
    jmp     .loop
.done:
    mov     rax, r8
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
