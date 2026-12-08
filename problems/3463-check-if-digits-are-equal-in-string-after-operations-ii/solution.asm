; LeetCode 3463. Check if Digits Are Equal in String After Operations II
; bool hasSameDigits(char *s)
; After repeatedly replacing adjacent digits by (a+b)%10, the final two
; digits are
;   f0 = sum C(N,i) * d[i]       (i = 0..N)
;   f1 = sum C(N,i) * d[i+1]     (i = 0..N)
; with N = len-2.  Compute both modulo 2 and modulo 5 using Lucas'
; theorem, then combine with CRT.
;
; System V AMD64 ABI: rdi = s, return value al

default rel

section .rodata
bin5:
    db 1
    db 1, 1
    db 1, 2, 1
    db 1, 3, 3, 1
    db 1, 4, 1, 4, 1

section .bss
align 4
hd_s20:
    resd 1
hd_s21:
    resd 1
hd_s50:
    resd 1
hd_s51:
    resd 1
hd_digits:
    resd 2

section .text
global hasSameDigits
hasSameDigits:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15

    mov     r12, rdi                ; s
    mov     dword [rel hd_s20], 0
    mov     dword [rel hd_s21], 0
    mov     dword [rel hd_s50], 0
    mov     dword [rel hd_s51], 0

    xor     r13d, r13d
.strlen:
    cmp     byte [r12 + r13], 0
    je      .len_done
    inc     r13d
    jmp     .strlen
.len_done:
    cmp     r13d, 2
    jl      .not_equal
    mov     r14d, r13d
    sub     r14d, 2                 ; N

    xor     ebx, ebx                ; i
.main_loop:
    cmp     ebx, r14d
    jg      .main_done

    movzx   r8d, byte [r12 + rbx]
    sub     r8d, '0'                ; d[i]
    lea     rax, [rbx + 1]
    movzx   r9d, byte [r12 + rax]
    sub     r9d, '0'                ; d[i+1]

    ; C(N,i) mod 2 is 1 iff i is a submask of N
    mov     rax, r14
    not     rax
    and     rax, rbx
    jnz     .skip_mod2
    mov     eax, r8d
    and     eax, 1
    xor     dword [rel hd_s20], eax
    mov     eax, r9d
    and     eax, 1
    xor     dword [rel hd_s21], eax
.skip_mod2:

    ; C(N,i) mod 5 via Lucas
    mov     r10d, 1                 ; coefficient
    mov     rdi, rbx                ; remaining i
    mov     rsi, r14                ; remaining N
.lucas:
    mov     rax, rsi
    or      rax, rdi
    jz      .lucas_done

    mov     rax, rsi
    xor     edx, edx
    mov     ecx, 5
    div     rcx
    mov     r11, rdx                ; a = N % 5

    mov     rax, rdi
    xor     edx, edx
    div     rcx
    cmp     rdx, r11                ; b > a ?
    ja      .coeff_zero

    mov     rax, r11
    lea     rax, [rax + 1]
    imul    rax, r11
    shr     rax, 1
    add     rax, rdx
    lea     rcx, [rel bin5]
    movzx   eax, byte [rcx + rax]
    imul    r10d, eax
    mov     eax, r10d
    xor     edx, edx
    mov     ecx, 5
    div     ecx
    mov     r10d, edx

    mov     rax, rsi
    xor     edx, edx
    mov     ecx, 5
    div     rcx
    mov     rsi, rax                ; N /= 5
    mov     rax, rdi
    xor     edx, edx
    div     rcx
    mov     rdi, rax                ; i /= 5
    jmp     .lucas
.coeff_zero:
    xor     r10d, r10d
.lucas_done:

    mov     eax, r8d
    imul    eax, r10d
    add     eax, dword [rel hd_s50]
    xor     edx, edx
    mov     ecx, 5
    div     ecx
    mov     dword [rel hd_s50], edx

    mov     eax, r9d
    imul    eax, r10d
    add     eax, dword [rel hd_s51]
    xor     edx, edx
    mov     ecx, 5
    div     ecx
    mov     dword [rel hd_s51], edx

    inc     ebx
    jmp     .main_loop
.main_done:

    ; CRT: x = s5 or s5 + 5, whichever has parity s2
    mov     eax, dword [rel hd_s20]
    mov     ecx, dword [rel hd_s50]
    mov     edx, ecx
    and     edx, 1
    cmp     edx, eax
    je      .digit0_ready
    add     ecx, 5
.digit0_ready:
    mov     dword [rel hd_digits], ecx

    mov     eax, dword [rel hd_s21]
    mov     ecx, dword [rel hd_s51]
    mov     edx, ecx
    and     edx, 1
    cmp     edx, eax
    je      .digit1_ready
    add     ecx, 5
.digit1_ready:
    mov     dword [rel hd_digits + 4], ecx

    mov     eax, dword [rel hd_digits]
    cmp     eax, dword [rel hd_digits + 4]
    sete    al
    movzx   eax, al
    jmp     .out

.not_equal:
    xor     eax, eax
.out:
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
