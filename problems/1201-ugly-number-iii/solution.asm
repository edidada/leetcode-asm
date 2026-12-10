; LeetCode 1201. Ugly Number III
; int nthUglyNumber(int n, int a, int b, int c)
;
; 二分答案 x：count(x) = x/a + x/b + x/c - x/lab - x/lac - x/lbc + x/labc
; 其中 lab = lcm(a,b) 等。count 单调不减，找最小的 x 使 count(x) >= n。
; labc 可能溢出 64 位，溢出时该项按 0 计。

section .bss
align 8
nu_a:    resq 1
nu_b:    resq 1
nu_c:    resq 1
nu_lab:  resq 1
nu_lac:  resq 1
nu_lbc:  resq 1
nu_labc: resq 1
nu_flag: resb 1

section .text

; rdi, rsi -> rax = gcd(rdi, rsi)
gcd64:
    mov     rax, rdi
    mov     rcx, rsi
.loop:
    test    rcx, rcx
    jz      .done
    xor     edx, edx
    div     rcx
    mov     rax, rcx
    mov     rcx, rdx
    jmp     .loop
.done:
    ret

; rdi = a, rsi = b -> rax = a/g*b（a,b <= 1e9 不会溢出），rdx = 溢出标记
lcm64:
    push    rbx
    push    r12
    mov     rbx, rdi
    mov     r12, rsi
    call    gcd64
    mov     rcx, rax
    mov     rax, rbx
    xor     edx, edx
    div     rcx
    mul     r12
    pop     r12
    pop     rbx
    ret

; rdi = x -> rax = count(x)
count64:
    push    rbx
    xor     ebx, ebx
    mov     rax, rdi
    xor     edx, edx
    div     qword [rel nu_a]
    add     rbx, rax
    mov     rax, rdi
    xor     edx, edx
    div     qword [rel nu_b]
    add     rbx, rax
    mov     rax, rdi
    xor     edx, edx
    div     qword [rel nu_c]
    add     rbx, rax
    mov     rax, rdi
    xor     edx, edx
    div     qword [rel nu_lab]
    sub     rbx, rax
    mov     rax, rdi
    xor     edx, edx
    div     qword [rel nu_lac]
    sub     rbx, rax
    mov     rax, rdi
    xor     edx, edx
    div     qword [rel nu_lbc]
    sub     rbx, rax
    cmp     byte [rel nu_flag], 0
    je      .done
    mov     rax, rdi
    xor     edx, edx
    div     qword [rel nu_labc]
    add     rbx, rax
.done:
    mov     rax, rbx
    pop     rbx
    ret

global nthUglyNumber
nthUglyNumber:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 8

    mov     r12d, edi                 ; n
    mov     r13d, esi                 ; a
    mov     r14d, edx                 ; b
    mov     r15d, ecx                 ; c
    mov     [rel nu_a], r13
    mov     [rel nu_b], r14
    mov     [rel nu_c], r15

    mov     rdi, r13
    mov     rsi, r14
    call    lcm64
    mov     [rel nu_lab], rax
    mov     rdi, r13
    mov     rsi, r15
    call    lcm64
    mov     [rel nu_lac], rax
    mov     rdi, r14
    mov     rsi, r15
    call    lcm64
    mov     [rel nu_lbc], rax

    mov     byte [rel nu_flag], 0
    mov     rdi, [rel nu_lab]
    mov     rsi, r15
    call    lcm64
    test    rdx, rdx
    jnz     .ovf
    mov     [rel nu_labc], rax
    mov     byte [rel nu_flag], 1
.ovf:
    ; hi = min(a, b, c) * n
    mov     rax, r13
    cmp     rax, r14
    jle     .m1
    mov     rax, r14
.m1:
    cmp     rax, r15
    jle     .m2
    mov     rax, r15
.m2:
    imul    rax, r12
    mov     rbp, rax                  ; hi
    mov     ebx, 1                    ; lo
.bs:
    cmp     rbx, rbp
    jge     .bsd
    lea     rdi, [rbx + rbp]
    shr     rdi, 1
    call    count64
    cmp     rax, r12
    jl      .loUp
    mov     rbp, rdi                  ; hi = mid
    jmp     .bs
.loUp:
    lea     rbx, [rdi + 1]            ; lo = mid + 1
    jmp     .bs
.bsd:
    mov     rax, rbx
    add     rsp, 8
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
