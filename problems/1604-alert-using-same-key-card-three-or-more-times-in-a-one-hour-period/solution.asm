; LeetCode 1604. Alert Using Same Key-Card Three or More Times in a One Hour Period
; char** alertNames(char** keyName, int keyNameSize, char** keyTime, int keyTimeSize, int* returnSize)

%define MXQ 100005

section .bss
nmp04:  resq MXQ
tim04:  resd MXQ
idx04:  resd MXQ
out04:  resq 1005
cnt04:  resd 1

section .text
extern qsort

; strcmp 风格：rdi/ rsi 为字符串指针 -> eax = -1/0/1
scmp04:
    xor     ecx, ecx
.l:
    movzx   eax, byte [rdi + rcx]
    movzx   edx, byte [rsi + rcx]
    cmp     eax, edx
    jl      .lt
    jg      .gt
    test    eax, eax
    jz      .eq
    inc     ecx
    jmp     .l
.lt:
    mov     eax, -1
    ret
.gt:
    mov     eax, 1
    ret
.eq:
    xor     eax, eax
    ret

; 按 (名字, 时间) 比较索引
cmp104:
    push    rbx
    push    r12
    mov     r12d, [rdi]
    mov     ebx, [rsi]
    lea     r8, [rel nmp04]
    movsxd  rax, r12d
    mov     rdi, [r8 + rax*8]
    movsxd  rax, ebx
    mov     rsi, [r8 + rax*8]
    call    scmp04
    test    eax, eax
    jnz     .d
    lea     r8, [rel tim04]
    movsxd  rax, r12d
    mov     eax, [r8 + rax*4]
    movsxd  rdx, ebx
    mov     edx, [r8 + rdx*4]
    cmp     eax, edx
    jl      .lt
    jg      .gt
    xor     eax, eax
    jmp     .d
.lt:
    mov     eax, -1
    jmp     .d
.gt:
    mov     eax, 1
.d:
    pop     r12
    pop     rbx
    ret

; 名称排序
cmpnm04:
    push    rbx
    mov     rbx, [rdi]
    mov     rsi, [rsi]
    mov     rdi, rbx
    call    scmp04
    pop     rbx
    ret

global alertNames
alertNames:
    push    rbp
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 56
    mov     rbp, rsp

    mov     rbx, rdi                 ; keyName
    mov     r12d, esi                ; n
    mov     r13, rdx                 ; keyTime
    mov     r14, r8                  ; returnSize
    ; 复制名字指针与时间
    lea     r8, [rel nmp04]
    lea     r9, [rel tim04]
    lea     r10, [rel idx04]
    xor     ecx, ecx
.cp:
    cmp     ecx, r12d
    jge     .cpd
    movsxd  rax, ecx
    mov     rdx, [rbx + rax*8]
    mov     [r8 + rax*8], rdx
    mov     rdx, [r13 + rax*8]
    ; 解析 HH:MM
    movzx   esi, byte [rdx]
    sub     esi, '0'
    imul    esi, esi, 10
    movzx   edi, byte [rdx+1]
    sub     edi, '0'
    add     esi, edi
    imul    esi, esi, 60
    movzx   edi, byte [rdx+3]
    sub     edi, '0'
    imul    edi, edi, 10
    movzx   r11d, byte [rdx+4]
    sub     r11d, '0'
    add     edi, r11d
    add     esi, edi
    mov     [r9 + rax*4], esi
    mov     [r10 + rax*4], ecx
    inc     ecx
    jmp     .cp
.cpd:
    lea     rdi, [rel idx04]
    movsxd  rsi, r12d
    mov     edx, 4
    lea     rcx, [rel cmp104]
    call    qsort wrt ..plt

    mov     dword [rel cnt04], 0
    xor     ecx, ecx                 ; i
.grp:
    cmp     ecx, r12d
    jge     .grpd
    mov     [rbp], ecx
    ; 组范围 [i, j)
    mov     r8d, ecx
    inc     r8d
.gr:
    cmp     r8d, r12d
    jge     .grd
    lea     r9, [rel idx04]
    movsxd  rax, ecx
    mov     eax, [r9 + rax*4]
    cdqe
    lea     r10, [rel nmp04]
    mov     rdi, [r10 + rax*8]
    movsxd  rax, r8d
    mov     eax, [r9 + rax*4]
    cdqe
    mov     rsi, [r10 + rax*8]
    mov     [rbp+8], r8
    mov     [rbp+24], ecx
    call    scmp04
    mov     r8, [rbp+8]
    mov     ecx, [rbp+24]
    test    eax, eax
    jnz     .grd
    inc     r8d
    jmp     .gr
.grd:
    mov     [rbp+16], r8             ; j
    ; 检查窗口
    mov     r9d, ecx
.win:
    mov     eax, r9d
    add     eax, 2
    cmp     eax, [rbp+16]
    jge     .wnd
    lea     r10, [rel idx04]
    lea     r11, [rel tim04]
    movsxd  rax, r9d
    mov     eax, [r10 + rax*4]
    cdqe
    mov     edi, [r11 + rax*4]
    mov     eax, r9d
    add     eax, 2
    cdqe
    mov     eax, [r10 + rax*4]
    cdqe
    mov     eax, [r11 + rax*4]
    sub     eax, edi
    cmp     eax, 60
    jg      .wnx
    ; 记录该名字
    lea     r10, [rel idx04]
    movsxd  rax, ecx
    mov     eax, [r10 + rax*4]
    cdqe
    lea     r11, [rel out04]
    mov     edx, [rel cnt04]
    movsxd  rdx, edx
    lea     r10, [rel nmp04]
    mov     rax, [r10 + rax*8]
    mov     [r11 + rdx*8], rax
    inc     dword [rel cnt04]
    jmp     .wnd
.wnx:
    inc     r9d
    jmp     .win
.wnd:
    mov     ecx, [rbp+16]
    jmp     .grp
.grpd:
    ; 输出排序
    mov     eax, [rel cnt04]
    test    eax, eax
    jz      .fin
    lea     rdi, [rel out04]
    movsxd  rsi, eax
    mov     edx, 8
    lea     rcx, [rel cmpnm04]
    call    qsort wrt ..plt
.fin:
    mov     eax, [rel cnt04]
    mov     [r14], eax
    lea     rax, [rel out04]
    add     rsp, 56
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    pop     rbp
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
