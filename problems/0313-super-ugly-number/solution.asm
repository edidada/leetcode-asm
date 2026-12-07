; LeetCode 313. Super Ugly Number
; int nthSuperUglyNumber(int n, int *primes, int k)
; 多指针 DP。
;
; System V AMD64 ABI: edi = n, rsi = primes, edx = k

default rel

section .bss
align 8
su_dp:
    resq 1000001
su_idx:
    resq 512
su_pr:
    resq 512
su_val:
    resq 512

section .text
global nthSuperUglyNumber
nthSuperUglyNumber:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    mov     r13d, edi           ; n
    mov     r12, rsi            ; primes
    mov     ebx, edx            ; k
    lea     r10, [rel su_dp]
    lea     r11, [rel su_idx]
    lea     rbp, [rel su_pr]
    lea     r14, [rel su_val]
    xor     ecx, ecx
.fill:
    cmp     ecx, ebx
    jge     .fill_done
    movsxd  rax, dword [r12 + rcx*4]
    mov     qword [rbp + rcx*8], rax
    mov     qword [r11 + rcx*8], 0
    mov     qword [r14 + rcx*8], rax
    inc     ecx
    jmp     .fill
.fill_done:
    mov     qword [r10], 1
    mov     r9d, 1              ; i
.outer:
    cmp     r9d, r13d
    jge     .out
    mov     r8, qword [r14]     ; min
    xor     ecx, ecx
.find:
    inc     ecx
    cmp     ecx, ebx
    jge     .found
    mov     rax, qword [r14 + rcx*8]
    cmp     rax, r8
    jge     .find
    mov     r8, rax
    jmp     .find
.found:
    mov     qword [r10 + r9*8], r8
    xor     ecx, ecx
.adv:
    cmp     ecx, ebx
    jge     .adv_done
    mov     rax, qword [r14 + rcx*8]
    cmp     rax, r8
    jne     .adv_next
    mov     rax, qword [r11 + rcx*8]
    inc     rax
    mov     qword [r11 + rcx*8], rax
    mov     rdx, qword [r10 + rax*8]
    imul    rdx, qword [rbp + rcx*8]
    mov     qword [r14 + rcx*8], rdx
.adv_next:
    inc     ecx
    jmp     .adv
.adv_done:
    inc     r9d
    jmp     .outer
.out:
    mov     rax, qword [r10 + r13*8 - 8]
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
