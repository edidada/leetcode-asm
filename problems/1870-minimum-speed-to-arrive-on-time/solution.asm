; LeetCode 1870. Minimum Speed to Arrive on Time
; int minSpeedOnTime(int* dist, int distSize, double hour)
;
; 二分速度，用浮点累加判断是否按时到达。

section .text
global minSpeedOnTime
minSpeedOnTime:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 32

    mov     rbx, rdi
    mov     r12d, esi
    movsd   [rsp+16], xmm0           ; hour
    mov     eax, r12d
    dec     eax
    cvtsi2sd xmm1, eax
    movsd   xmm2, [rsp+16]
    comisd  xmm2, xmm1
    jbe     .bad                     ; hour <= n-1 → 不可能
    mov     r14d, 1
    mov     r15d, 10000000
.bin:
    cmp     r14d, r15d
    jge     .bind
    mov     eax, r14d
    add     eax, r15d
    shr     eax, 1
    mov     [rsp], eax
    mov     edi, eax
    call    time70
    movsd   xmm2, [rsp+16]
    comisd  xmm0, xmm2
    jbe     .ok
    mov     eax, [rsp]
    inc     eax
    mov     r14d, eax
    jmp     .bin
.ok:
    mov     eax, [rsp]
    mov     r15d, eax
    jmp     .bin
.bind:
    mov     eax, r14d
    jmp     .ret
.bad:
    mov     eax, -1
.ret:
    add     rsp, 32
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

; edi = speed；返回 xmm0 = 总耗时（小时）。需要 rbx = dist, r12d = n
time70:
    push    rbx
    push    r12
    push    r13
    movsxd  r13, edi                 ; speed
    xorpd   xmm0, xmm0
    xor     ecx, ecx
.t:
    mov     eax, r12d
    dec     eax
    cmp     ecx, eax
    jge     .last
    movsxd  rax, ecx
    movsxd  r8, dword [rbx + rax*4]
    mov     rax, r8
    xor     edx, edx
    div     r13                      ; rax = 商, rdx = 余数
    test    rdx, rdx
    jz      .addq
    inc     rax
.addq:
    cvtsi2sd xmm1, rax
    addsd   xmm0, xmm1
    inc     ecx
    jmp     .t
.last:
    mov     eax, r12d
    dec     eax
    movsxd  rax, eax
    movsxd  r8, dword [rbx + rax*4]
    cvtsi2sd xmm1, r8
    cvtsi2sd xmm2, r13
    divsd   xmm1, xmm2
    addsd   xmm0, xmm1
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
