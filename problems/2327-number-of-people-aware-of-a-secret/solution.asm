; LeetCode 2327. Number of People Aware of a Secret
; int peopleAwareOfSecret(int n, int delay, int forget)
; dp[d] 表示第 d 天第一次知道秘密的人数。第 i 天新增人数等于所有仍在分享期内
; 的新增人数之和：j 满足 i-forget+1 <= j <= i-delay。
;
; System V AMD64 ABI: edi = n, esi = delay, edx = forget

default rel

section .bss
align 4
pas_dp: resd 1005

section .text
global peopleAwareOfSecret
peopleAwareOfSecret:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15
    mov     r12d, edi               ; n
    mov     r13d, esi               ; delay
    mov     r14d, edx               ; forget
    lea     r15, [rel pas_dp]

    mov     dword [r15], 1
    mov     ebx, 1                  ; day
.day_loop:
    cmp     ebx, r12d
    jge     .sum

    ; lo = max(0, day - forget + 1)
    mov     ecx, ebx
    sub     ecx, r14d
    inc     ecx
    test    ecx, ecx
    jns     .lo_ok
    xor     ecx, ecx
.lo_ok:
    ; hi = day - delay
    mov     edx, ebx
    sub     edx, r13d
    xor     eax, eax
    cmp     edx, ecx
    jl      .store

.add_loop:
    mov     esi, dword [r15 + rcx*4]
    add     eax, esi
    cmp     eax, 1000000007
    jb      .no_mod
    sub     eax, 1000000007
.no_mod:
    inc     ecx
    cmp     ecx, edx
    jle     .add_loop

.store:
    mov     dword [r15 + rbx*4], eax
    inc     ebx
    jmp     .day_loop

.sum:
    ; 第 n 天仍记得秘密的人：学习日为 max(0, n-forget) .. n-1
    mov     ecx, r12d
    sub     ecx, r14d
    test    ecx, ecx
    jns     .sum_lo_ok
    xor     ecx, ecx
.sum_lo_ok:
    xor     eax, eax
.sum_loop:
    cmp     ecx, r12d
    jge     .done
    mov     edx, dword [r15 + rcx*4]
    add     eax, edx
    cmp     eax, 1000000007
    jb      .sum_no_mod
    sub     eax, 1000000007
.sum_no_mod:
    inc     ecx
    jmp     .sum_loop

.done:
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
