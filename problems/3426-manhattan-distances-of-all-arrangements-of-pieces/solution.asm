; LeetCode 3426. Manhattan Distances of All Arrangements of Pieces
; int distanceSum(int m, int n, int k)
; Sum of Manhattan distances over all pairs of cells in an m x n grid is
;   n^2 * (m^3 - m) / 6 + m^2 * (n^3 - n) / 6
; Every fixed pair of cells occurs in C(m*n-2, k-2) arrangements, so the
; answer is that sum multiplied by the binomial coefficient modulo 1e9+7.
;
; System V AMD64 ABI: edi = m, esi = n, edx = k, return value eax

default rel

section .text
global distanceSum
distanceSum:
    cmp     edx, 2
    jl      .zero

    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15

    mov     r12d, edi               ; m
    mov     r13d, esi               ; n
    mov     r14d, edx               ; k
    mov     r15, 1000000007         ; MOD

    ; N = m * n - 2
    mov     eax, r12d
    imul    rax, r13
    sub     rax, 2
    mov     rbx, rax                ; N

    ; K = k - 2, reject K > N
    mov     ebp, r14d
    sub     ebp, 2
    js      .zero_pop
    movsxd  rbp, ebp
    cmp     rbp, rbx
    ja      .zero_pop

    ; numerator and denominator of C(N, K)
    mov     r8, 1                   ; num
    mov     r9, 1                   ; den
    xor     ecx, ecx
.comb_loop:
    inc     rcx
    cmp     rcx, rbp
    ja      .comb_done

    mov     rax, rbx
    sub     rax, rbp
    add     rax, rcx                ; N - K + i
    xor     edx, edx
    div     r15
    mov     rax, rdx
    imul    r8, rax
    mov     rax, r8
    xor     edx, edx
    div     r15
    mov     r8, rdx                 ; num = num * term % MOD

    mov     rax, r9
    imul    rax, rcx
    xor     edx, edx
    div     r15
    mov     r9, rdx                 ; den = den * i % MOD
    jmp     .comb_loop

.comb_done:
    mov     rdi, r9
    mov     esi, 1000000005         ; MOD - 2
    call    modpow
    imul    r8, rax
    mov     rax, r8
    xor     edx, edx
    div     r15
    mov     r14, rdx                ; comb

    ; term1 = n^2 * ((m^3 - m) / 6)
    mov     eax, r12d
    imul    rax, rax
    imul    rax, r12
    sub     rax, r12
    xor     edx, edx
    mov     ecx, 6
    div     rcx
    xor     edx, edx
    div     r15
    mov     r10, rdx                ; A mod MOD

    mov     eax, r13d
    imul    rax, rax                ; n^2
    xor     edx, edx
    div     r15
    mov     rax, rdx
    imul    rax, r10
    xor     edx, edx
    div     r15
    mov     r10, rdx                ; term1

    ; term2 = m^2 * ((n^3 - n) / 6)
    mov     eax, r13d
    imul    rax, rax
    imul    rax, r13
    sub     rax, r13
    xor     edx, edx
    mov     ecx, 6
    div     rcx
    xor     edx, edx
    div     r15
    mov     r11, rdx                ; B mod MOD

    mov     eax, r12d
    imul    rax, rax                ; m^2
    xor     edx, edx
    div     r15
    mov     rax, rdx
    imul    rax, r11
    xor     edx, edx
    div     r15
    mov     r11, rdx                ; term2

    ; total = (term1 + term2) % MOD
    mov     rax, r10
    add     rax, r11
    xor     edx, edx
    div     r15
    mov     rax, rdx

    ; answer = total * comb % MOD
    imul    rax, r14
    xor     edx, edx
    div     r15
    mov     eax, edx
    jmp     .out

.zero_pop:
    xor     eax, eax
.out:
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

.zero:
    xor     eax, eax
    ret

; rax = base ^ exp mod 1e9+7
; rdi = base, esi = exp; preserves r8 and r9
modpow:
    mov     r10, 1000000007
    mov     r11, 1
    mov     ecx, esi
.mp_loop:
    test    ecx, ecx
    jz      .mp_done
    test    ecx, 1
    jz      .mp_square
    mov     rax, r11
    imul    rax, rdi
    xor     edx, edx
    div     r10
    mov     r11, rdx
.mp_square:
    imul    rdi, rdi
    mov     rax, rdi
    xor     edx, edx
    div     r10
    mov     rdi, rdx
    shr     ecx, 1
    jmp     .mp_loop
.mp_done:
    mov     rax, r11
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
