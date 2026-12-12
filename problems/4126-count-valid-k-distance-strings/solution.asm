; LeetCode 4126. Count Valid K-Distance Strings
; int countValidStrings(int n, int k)
;
; 按模 k 的余数把下标分成若干条链，链内相邻字符必须不同：
; 每条链首字符 26 种选择，链上其余位置各 25 种选择。
; 链的数量是 min(n, k)，除链首以外的字符数是 n - min(n, k)。
; 答案 = 26^min(n,k) * 25^(n-min(n,k)) mod 1e9+7。
;
; System V AMD64 ABI: edi = n, esi = k

default rel

%define MOD 1000000007

section .text

; 取模乘法：rax = (rdi * rsi) % MOD
; 两个因子都小于 2^31，乘积小于 2^62，64 位无符号除法即可。
mulmod:
    mov     rax, rdi
    imul    rax, rsi
    xor     edx, edx
    mov     rcx, MOD
    div     rcx
    mov     rax, rdx
    ret

; 快速幂：rax = base^exp % MOD，rdi = base，rsi = exp
powmod:
    push    rbx
    push    r12
    mov     rbx, rdi                ; base
    mov     r12, rsi                ; exp
    mov     r8, 1                   ; result
.loop:
    test    r12, r12
    jz      .done
    test    r12, 1
    jz      .square
    mov     rdi, r8
    mov     rsi, rbx
    call    mulmod
    mov     r8, rax
.square:
    mov     rdi, rbx
    mov     rsi, rbx
    call    mulmod
    mov     rbx, rax
    shr     r12, 1
    jmp     .loop
.done:
    mov     rax, r8
    pop     r12
    pop     rbx
    ret

global countValidStrings
countValidStrings:
    push    rbx
    push    r12
    push    r13

    mov     r12d, edi               ; n
    mov     r13d, esi               ; k
    mov     ebx, r12d               ; m = min(n, k)
    cmp     ebx, r13d
    jle     .have_m
    mov     ebx, r13d
.have_m:
    mov     edi, 26
    mov     esi, ebx
    call    powmod
    mov     r13, rax                ; 26^m

    mov     edi, 25
    mov     esi, r12d
    sub     esi, ebx                ; n - m
    call    powmod                  ; rax = 25^(n-m)

    mov     rdi, r13
    mov     rsi, rax
    call    mulmod

    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
