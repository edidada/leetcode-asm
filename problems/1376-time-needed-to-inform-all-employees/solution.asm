; LeetCode 1376. Time Needed to Inform All Employees
; int numOfMinutes(int n, int headID, int* manager, int managerSize,
;                  int* informTime, int informTimeSize)
;
; 按 manager 建树，从 headID 做 BFS，累计到达每个节点的时间，取最大值。

section .bss
align 16
ch76:  resd 100005
nx76:  resd 100005
q76:   resd 100005
tm76:  resd 100005

section .text
global numOfMinutes
numOfMinutes:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 40

    mov     [rsp], edi
    mov     r12d, esi                 ; headID
    mov     rbx, rdx                  ; manager
    mov     r13, r8                   ; informTime

    lea     rdi, [rel ch76]
    mov     ecx, 100005
    mov     eax, -1
    rep stosd

    xor     r14d, r14d                ; i
.b:
    cmp     r14d, [rsp]
    jge     .bd
    cmp     r14d, r12d
    je      .bn
    movsxd  rax, r14d
    movsxd  rcx, dword [rbx + rax*4]
    lea     rsi, [rel ch76]
    mov     edx, [rsi + rcx*4]
    lea     r8, [rel nx76]
    mov     [r8 + rax*4], edx
    mov     [rsi + rcx*4], r14d
.bn:
    inc     r14d
    jmp     .b
.bd:
    ; BFS
    lea     r8, [rel q76]
    lea     r9, [rel tm76]
    mov     [r8], r12d
    mov     dword [r9 + r12*4], 0
    xor     r10d, r10d                ; head
    mov     r11d, 1                   ; tail
    xor     r15d, r15d                ; 答案
.bfs:
    cmp     r10d, r11d
    jge     .fin
    movsxd  rax, dword [r8 + r10*4]
    inc     r10d
    movsxd  rdx, eax
    mov     ecx, [r9 + rdx*4]         ; 到达时间
    cmp     ecx, r15d
    jle     .nc
    mov     r15d, ecx
.nc:
    mov     esi, [r13 + rdx*4]        ; 通知耗时
    add     ecx, esi                  ; 子树到达时间
    lea     rsi, [rel ch76]
    mov     edi, [rsi + rdx*4]
.ch:
    cmp     edi, -1
    je      .bfs
    movsxd  rdi, edi
    mov     [r9 + rdi*4], ecx
    mov     [r8 + r11*4], edi
    inc     r11d
    lea     rsi, [rel nx76]
    mov     edi, [rsi + rdi*4]
    jmp     .ch
.fin:
    mov     eax, r15d
    add     rsp, 40
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits