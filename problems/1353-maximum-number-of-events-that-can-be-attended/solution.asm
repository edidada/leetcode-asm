; LeetCode 1353. Maximum Number of Events That Can Be Attended
; int maxEvents(int** events, int eventsSize, int* eventsColSize)
;
; 按天扫描：每天把当天开始的会议压进「按结束日最小堆」，丢掉已过期的，
; 然后参加结束最早的一个。

section .bss
align 16
hs53:   resd 100002
nx53:   resd 100002
hp53:   resd 100002

section .text
global maxEvents
maxEvents:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 40

    mov     rbx, rdi
    mov     r12d, esi
    test    r12d, r12d
    jz      .zero

    lea     rdi, [rel hs53]
    mov     ecx, 100002
    mov     eax, -1
    rep stosd

    xor     r13d, r13d                ; i
    xor     r14d, r14d                ; maxDay
.b:
    cmp     r13d, r12d
    jge     .bd
    mov     rax, [rbx + r13*8]
    movsxd  rcx, dword [rax]
    movsxd  rdx, dword [rax + 4]
    lea     rsi, [rel hs53]
    mov     edi, [rsi + rcx*4]
    lea     r8, [rel nx53]
    mov     [r8 + r13*4], edi
    mov     [rsi + rcx*4], r13d
    cmp     edx, r14d
    jle     .bn
    mov     r14d, edx
.bn:
    inc     r13d
    jmp     .b
.bd:
    lea     r8, [rel hp53]            ; 堆
    xor     r9d, r9d                  ; 堆大小
    xor     r10d, r10d                ; 答案
    mov     r11d, 1                   ; day
.day:
    cmp     r11d, r14d
    jg      .fin
    ; 当天开始的会议入堆
    lea     rsi, [rel hs53]
    movsxd  rax, r11d
    mov     edi, [rsi + rax*4]
.ins:
    cmp     edi, -1
    je      .insd
    mov     rax, [rbx + rdi*8]
    mov     ecx, [rax + 4]            ; end
    ; 上浮
    mov     edx, r9d
    inc     r9d
.ip:
    test    edx, edx
    jz      .ipd
    mov     esi, edx
    dec     esi
    shr     esi, 1
    cmp     [r8 + rsi*4], ecx
    jle     .ipd
    mov     eax, [r8 + rsi*4]
    mov     [r8 + rdx*4], eax
    mov     edx, esi
    jmp     .ip
.ipd:
    mov     [r8 + rdx*4], ecx
    lea     rsi, [rel nx53]
    movsxd  rax, edi
    mov     edi, [rsi + rax*4]
    jmp     .ins
.insd:
    ; 丢掉过期
.exp:
    test    r9d, r9d
    jz      .expd
    cmp     [r8], r11d
    jge     .expd
    ; 弹出堆顶
    dec     r9d
    mov     ecx, [r8 + r9*4]
    xor     edx, edx
.sd:
    lea     esi, [rdx + rdx]
    inc     esi
    cmp     esi, r9d
    jge     .sdd
    mov     edi, esi
    inc     edi
    cmp     edi, r9d
    jge     .sdc
    mov     eax, [r8 + rdi*4]
    cmp     eax, [r8 + rsi*4]
    jge     .sdc
    mov     esi, edi
.sdc:
    cmp     [r8 + rsi*4], ecx
    jge     .sdd
    mov     eax, [r8 + rsi*4]
    mov     [r8 + rdx*4], eax
    mov     edx, esi
    jmp     .sd
.sdd:
    mov     [r8 + rdx*4], ecx
    jmp     .exp
.expd:
    test    r9d, r9d
    jz      .dn
    ; 参加一个
    dec     r9d
    mov     ecx, [r8 + r9*4]
    xor     edx, edx
.sd2:
    lea     esi, [rdx + rdx]
    inc     esi
    cmp     esi, r9d
    jge     .sd2d
    mov     edi, esi
    inc     edi
    cmp     edi, r9d
    jge     .sd2c
    mov     eax, [r8 + rdi*4]
    cmp     eax, [r8 + rsi*4]
    jge     .sd2c
    mov     esi, edi
.sd2c:
    cmp     [r8 + rsi*4], ecx
    jge     .sd2d
    mov     eax, [r8 + rsi*4]
    mov     [r8 + rdx*4], eax
    mov     edx, esi
    jmp     .sd2
.sd2d:
    mov     [r8 + rdx*4], ecx
    inc     r10d
.dn:
    inc     r11d
    jmp     .day
.fin:
    mov     eax, r10d
    jmp     .ret
.zero:
    xor     eax, eax
.ret:
    add     rsp, 40
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits