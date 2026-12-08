; LeetCode 3472. Longest Palindromic Subsequence After at Most K Operations
; int longestPalindromicSubsequence(char *s, int k)
; dp[i][j][c] = longest palindromic subsequence in s[i..j] using at most c
; changes.  Matching s[i] and s[j] costs their cyclic alphabet distance.
;
; System V AMD64 ABI: rdi = s, esi = k, return value eax

default rel

section .bss
align 4
lp_dp:
    resd 8100000

section .text
global longestPalindromicSubsequence
longestPalindromicSubsequence:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 64

    mov     r12, rdi                ; s
    mov     r14d, esi               ; k
    xor     r13d, r13d
.strlen:
    cmp     byte [r12 + r13], 0
    je      .len_done
    inc     r13d
    jmp     .strlen
.len_done:
    lea     r15, [rel lp_dp]
    mov     ebp, r14d
    inc     ebp                     ; stride = k + 1

    ; byte offsets
    mov     eax, ebp
    shl     eax, 2
    mov     r9d, eax                ; stepC
    neg     r9d
    movsxd  r9, r9d                 ; -stepC (sign extended)
    mov     eax, r13d
    imul    eax, ebp
    shl     eax, 2
    mov     r8d, eax                ; stepRow
    mov     eax, r13d
    dec     eax
    imul    eax, ebp
    shl     eax, 2
    mov     r10d, eax               ; stepDiag

    ; length 1: all budgets are 1
    xor     ecx, ecx                ; i
.init_loop:
    cmp     ecx, r13d
    jge     .init_done
    mov     eax, ecx
    imul    eax, r13d
    add     eax, ecx
    imul    eax, ebp
    shl     rax, 2
    lea     rdi, [r15 + rax]
    xor     edx, edx
.init_c:
    cmp     edx, r14d
    jg      .init_next
    mov     dword [rdi + rdx*4], 1
    inc     edx
    jmp     .init_c
.init_next:
    inc     ecx
    jmp     .init_loop
.init_done:

    mov     dword [rsp + 24], 2     ; len
.len_loop:
    mov     eax, dword [rsp + 24]
    cmp     eax, r13d
    jg      .answer

    mov     dword [rsp + 28], 0     ; i
.i_loop:
    mov     eax, dword [rsp + 28]
    add     eax, dword [rsp + 24]
    cmp     eax, r13d
    jg      .next_len

    mov     eax, dword [rsp + 28]
    add     eax, dword [rsp + 24]
    dec     eax
    mov     dword [rsp + 32], eax   ; j

    ; d = cyclic distance between s[i] and s[j]
    mov     ecx, dword [rsp + 28]
    movsxd  rcx, ecx
    movzx   eax, byte [r12 + rcx]
    mov     edx, dword [rsp + 32]
    movsxd  rdx, edx
    movzx   edx, byte [r12 + rdx]
    sub     eax, edx
    mov     ecx, eax
    sar     ecx, 31
    xor     eax, ecx
    sub     eax, ecx
    cmp     eax, 13
    jle     .dist_ok
    mov     ecx, 26
    sub     ecx, eax
    mov     eax, ecx
.dist_ok:
    mov     dword [rsp + 36], eax   ; d

    ; base pointer for (i, j, 0)
    mov     eax, dword [rsp + 28]
    imul    eax, r13d
    add     eax, dword [rsp + 32]
    imul    eax, ebp
    shl     rax, 2
    lea     rbx, [r15 + rax]

    xor     r11d, r11d              ; c
.c_loop:
    cmp     r11d, r14d
    jg      .next_i

    lea     rsi, [rbx + r8]
    mov     eax, dword [rsi + r11*4]   ; dp[i+1][j][c]
    lea     rsi, [rbx + r9]
    mov     edx, dword [rsi + r11*4]   ; dp[i][j-1][c]
    cmp     edx, eax
    cmovg   eax, edx

    mov     ecx, dword [rsp + 36]
    cmp     r11d, ecx
    jl      .store_cell

    xor     edx, edx                ; diagonal contribution
    cmp     dword [rsp + 24], 2
    je      .diag_zero
    mov     ecx, r11d
    sub     ecx, dword [rsp + 36]
    movsxd  rcx, ecx
    lea     rsi, [rbx + r10]
    mov     edx, dword [rsi + rcx*4]
.diag_zero:
    add     edx, 2
    cmp     edx, eax
    cmovg   eax, edx

.store_cell:
    mov     dword [rbx + r11*4], eax
    inc     r11d
    jmp     .c_loop
.next_i:
    inc     dword [rsp + 28]
    jmp     .i_loop
.next_len:
    inc     dword [rsp + 24]
    jmp     .len_loop

.answer:
    mov     eax, r13d
    dec     eax
    imul    eax, ebp
    add     eax, r14d
    shl     rax, 2
    mov     eax, dword [r15 + rax]

    add     rsp, 64
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
