; LeetCode 874. Walking Robot Simulation
; int robotSim(int* commands, int commandsSize, int** obstacles, int obstaclesSize, int* obstaclesColSize)

extern qsort

%define MAXO 10000

section .bss
align 8
keys: resq MAXO

section .text
cmp_q:
    mov     rax, [rdi]
    mov     rdx, [rsi]
    cmp     rax, rdx
    jl      .lt
    jg      .gt
    xor     eax, eax
    ret
.lt:
    mov     eax, -1
    ret
.gt:
    mov     eax, 1
    ret

; keys_has(keys, count, key) -> eax
keys_has:
    xor     ecx, ecx
    mov     r8, rsi
    dec     r8
.loop:
    cmp     rcx, r8
    jg      .no
    mov     rax, rcx
    add     rax, r8
    sar     rax, 1
    cmp     qword [rdi + rax*8], rdx
    jl      .lo
    jg      .hi
    mov     eax, 1
    ret
.lo:
    lea     rcx, [rax + 1]
    jmp     .loop
.hi:
    lea     r8, [rax - 1]
    jmp     .loop
.no:
    xor     eax, eax
    ret

global robotSim
robotSim:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 24            ; [rsp+8]=nx, [rsp+12]=ny，保持 16 字节对齐

    mov     rbx, rdi           ; commands
    mov     r12d, esi          ; commandsSize
    mov     r13, rdx           ; obstacles（先借用）
    mov     r14d, ecx          ; obstaclesSize

    lea     rdi, [rel keys]
    xor     ecx, ecx
.kb:
    cmp     ecx, r14d
    jge     .kbd
    movsxd  rax, ecx
    mov     rsi, [r13 + rax*8]
    mov     r8d, [rsi]
    add     r8d, 10000
    imul    r8d, 20001
    mov     r9d, [rsi + 4]
    add     r9d, 10000
    add     r8d, r9d
    movsxd  r8, r8d
    mov     [rdi + rax*8], r8
    inc     ecx
    jmp     .kb
.kbd:
    lea     rdi, [rel keys]
    movsxd  rsi, r14d
    mov     edx, 8
    lea     rcx, [rel cmp_q]
    call    qsort wrt ..plt

    xor     r11d, r11d         ; 方向 0 北 1 东 2 南 3 西
    xor     ebp, ebp           ; x
    xor     r15d, r15d         ; y
    xor     r10d, r10d         ; 最优距离平方
    xor     r13d, r13d         ; 命令下标
.cmd:
    cmp     r13d, r12d
    jge     .done
    movsxd  rax, r13d
    mov     eax, [rbx + rax*4]
    cmp     eax, -1
    je      .left
    cmp     eax, -2
    je      .right
    test    eax, eax
    jle     .cnext
    mov     r9d, eax           ; 剩余步数
.step:
    test    r9d, r9d
    jz      .cnext
    mov     eax, ebp
    mov     edx, r15d
    test    r11d, r11d
    jz      .n
    cmp     r11d, 1
    je      .e
    cmp     r11d, 2
    je      .s
    dec     eax                ; 西
    jmp     .nxy
.n:
    inc     edx
    jmp     .nxy
.e:
    inc     eax
    jmp     .nxy
.s:
    dec     edx
.nxy:
    mov     [rsp + 8], eax
    mov     [rsp + 12], edx
    add     eax, 10000
    imul    eax, 20001
    add     edx, 10000
    add     eax, edx
    movsxd  rdx, eax
    lea     rdi, [rel keys]
    movsxd  rsi, r14d
    call    keys_has
    test    eax, eax
    jnz     .cnext             ; 撞墙，停在原地
    mov     eax, [rsp + 8]
    mov     ebp, eax
    mov     eax, [rsp + 12]
    mov     r15d, eax
    mov     eax, ebp
    imul    eax, eax
    mov     edx, r15d
    imul    edx, edx
    add     eax, edx
    cmp     eax, r10d
    jle     .nbest
    mov     r10d, eax
.nbest:
    dec     r9d
    jmp     .step
.left:                         ; -1：右转 90°
    mov     eax, r11d
    inc     eax
    and     eax, 3
    mov     r11d, eax
    jmp     .cnext
.right:                        ; -2：左转 90°
    mov     eax, r11d
    add     eax, 3
    and     eax, 3
    mov     r11d, eax
    jmp     .cnext
.cnext:
    inc     r13d
    jmp     .cmd
.done:
    mov     eax, r10d
    add     rsp, 24
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits