; LeetCode 1922. Count Good Numbers
; int countGoodNumbers(long long n)
; 下标从 0 开始：偶数位有 5 种选择，奇数位有 4 种选择。
; 答案 = 5^ceil(n/2) * 4^floor(n/2) mod (1e9 + 7)，用快速幂计算。
;
; System V AMD64 ABI: rdi = n, 返回值 eax

default rel

section .text
global countGoodNumbers
countGoodNumbers:
    push    rbx
    push    r12

    mov     rbx, rdi                ; n
    lea     rax, [rbx + 1]
    shr     rax, 1                  ; 偶数位个数 = (n + 1) / 2
    mov     rsi, rax
    mov     rdi, 5
    call    modpow
    mov     r12, rax                ; 5^(偶数位个数)

    mov     rsi, rbx
    shr     rsi, 1                  ; 奇数位个数 = n / 2
    mov     rdi, 4
    call    modpow

    imul    rax, r12
    xor     edx, edx
    mov     rcx, 1000000007
    div     rcx
    mov     rax, rdx

    pop     r12
    pop     rbx
    ret

; long long modpow(long long base, long long exp)
; rdi = base, rsi = exp, 返回值 rax = base^exp mod 1e9+7
modpow:
    mov     r8, 1                   ; result
    mov     r9, 1000000007          ; modulus
    mov     rcx, rdi                ; base
    mov     r10, rsi                ; exp
.loop:
    test    r10, r10
    jz      .done
    test    r10, 1
    jz      .skip_mul
    mov     rax, r8
    imul    rax, rcx
    xor     edx, edx
    div     r9
    mov     r8, rdx
.skip_mul:
    mov     rax, rcx
    imul    rax, rcx
    xor     edx, edx
    div     r9
    mov     rcx, rdx
    shr     r10, 1
    jmp     .loop
.done:
    mov     rax, r8
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
