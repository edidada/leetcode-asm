; LeetCode 3290. Maximum Multiplication Score
; long long maxScore(int *a, int aSize, int *b, int bSize)
; dp[t] 表示从 b 中已选出 t 个下标时的最大得分，倒序更新 t = 4..1。
;
; System V AMD64 ABI: rdi = a, esi = aSize, rdx = b, ecx = bSize, 返回值 rax

default rel

section .text
global maxScore
maxScore:
    push    rbp
    mov     rbp, rsp
    sub     rsp, 48

    mov     qword [rbp - 40], 0
    mov     rax, 0xC000000000000000
    mov     qword [rbp - 32], rax
    mov     qword [rbp - 24], rax
    mov     qword [rbp - 16], rax
    mov     qword [rbp - 8], rax

    mov     r11d, ecx               ; bSize
    xor     r9d, r9d
.outer:
    cmp     r9d, r11d
    jge     .done
    movsxd  r8, dword [rdx + r9*4]  ; b[i]
    mov     r10d, 4
.inner:
    test    r10d, r10d
    jz      .next_i
    mov     rax, qword [rbp - 40 + r10*8 - 8]   ; dp[t-1]
    mov     rcx, 0xC000000000000000
    cmp     rax, rcx
    je      .skip
    movsxd  rcx, dword [rdi + r10*4 - 4]        ; a[t-1]
    imul    rcx, r8
    add     rax, rcx
    mov     rcx, qword [rbp - 40 + r10*8]       ; dp[t]
    cmp     rax, rcx
    jle     .skip
    mov     qword [rbp - 40 + r10*8], rax
.skip:
    dec     r10d
    jmp     .inner
.next_i:
    inc     r9d
    jmp     .outer
.done:
    mov     rax, qword [rbp - 8]
    mov     rsp, rbp
    pop     rbp
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
