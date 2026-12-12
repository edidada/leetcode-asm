; LeetCode 752. Open the Lock
; int openLock(char **deadends, int deadendsSize, char *target)
; 把 4 位数字压成 0..9999 的状态做 BFS，起点 0000，遇到死锁状态不入队。
;
; System V AMD64 ABI: rdi = deadends, esi = deadendsSize, rdx = target

default rel

section .bss
align 8
ol_dead:  resb 10000
ol_visit: resb 10000
ol_queue: resd 10000
ol_p:     resd 1
ol_p10:   resd 1
ol_high:  resd 1
ol_low:   resd 1
ol_digit: resd 1

section .text
global openLock
openLock:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15

    mov     r12, rdi                ; deadends
    mov     r13d, esi               ; deadendsSize
    mov     r14, rdx                ; target 字符串

    lea     rdi, [rel ol_dead]
    xor     eax, eax
    mov     ecx, 10000
    rep     stosb
    lea     rdi, [rel ol_visit]
    mov     ecx, 10000
    rep     stosb

    xor     ecx, ecx
.dl:
    cmp     ecx, r13d
    jge     .dlend
    movsxd  rax, ecx
    mov     rsi, [r12 + rax*8]
    xor     edx, edx
    xor     r8d, r8d
.dlchar:
    cmp     r8d, 4
    jge     .dlput
    imul    edx, 10
    movzx   eax, byte [rsi + r8]
    sub     eax, '0'
    add     edx, eax
    inc     r8d
    jmp     .dlchar
.dlput:
    lea     rdi, [rel ol_dead]
    mov     byte [rdi + rdx], 1
    inc     ecx
    jmp     .dl
.dlend:
    xor     ebp, ebp                ; 目标状态
    xor     r8d, r8d
.tchar:
    cmp     r8d, 4
    jge     .tend
    imul    ebp, 10
    movzx   eax, byte [r14 + r8]
    sub     eax, '0'
    add     ebp, eax
    inc     r8d
    jmp     .tchar
.tend:
    lea     rdi, [rel ol_dead]
    cmp     byte [rdi], 0
    je      .start
    mov     eax, -1
    jmp     .out
.start:
    lea     rsi, [rel ol_queue]
    mov     dword [rsi], 0
    lea     rdi, [rel ol_visit]
    mov     byte [rdi], 1
    xor     r8d, r8d                ; head
    mov     r9d, 1                  ; tail
    xor     r10d, r10d              ; 距离
.bfs:
    cmp     r8d, r9d
    jge     .fail
    mov     r11d, r9d               ; 本层结束位置
.level:
    cmp     r8d, r11d
    jge     .nextlevel
    movsxd  rax, r8d
    mov     ebx, [rsi + rax*4]
    inc     r8d
    cmp     ebx, ebp
    je      .found
    xor     ecx, ecx                ; 轮子
.wheel:
    cmp     ecx, 4
    jge     .level
    ; p = 10^wheel, p10 = 10*p
    mov     eax, 1
    mov     edi, ecx
.pw:
    test    edi, edi
    jz      .pwok
    imul    eax, 10
    dec     edi
    jmp     .pw
.pwok:
    mov     [rel ol_p], eax
    imul    eax, 10
    mov     [rel ol_p10], eax
    ; high = state / p10, rest = state % p10
    mov     eax, ebx
    xor     edx, edx
    div     dword [rel ol_p10]
    mov     [rel ol_high], eax
    mov     eax, edx
    xor     edx, edx
    div     dword [rel ol_p]
    mov     [rel ol_digit], eax     ; 该轮数字
    mov     [rel ol_low], edx       ; 轮子以下低位
    ; +1
    mov     eax, [rel ol_digit]
    inc     eax
    cmp     eax, 10
    jl      .plusok
    xor     eax, eax
.plusok:
    call    build_state
    mov     r13d, eax
    call    try_push
    ; -1
    mov     eax, [rel ol_digit]
    dec     eax
    jns     .minusok
    mov     eax, 9
.minusok:
    call    build_state
    mov     r13d, eax
    call    try_push
    inc     ecx
    jmp     .wheel
.nextlevel:
    inc     r10d
    jmp     .bfs
.found:
    mov     eax, r10d
    jmp     .out
.fail:
    mov     eax, -1
.out:
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

; 由 ol_high / ol_p / ol_p10 / ol_low 与新数字 eax 组合出新状态，返回 eax
build_state:
    mov     edx, [rel ol_high]
    imul    edx, [rel ol_p10]
    mov     edi, [rel ol_p]
    imul    eax, edi
    add     edx, eax
    add     edx, [rel ol_low]
    mov     eax, edx
    ret

; 入队：r13d = 状态；只破坏 rax/rdx/rdi
try_push:
    lea     rdi, [rel ol_dead]
    cmp     byte [rdi + r13], 0
    jne     .tp_ret
    lea     rdi, [rel ol_visit]
    cmp     byte [rdi + r13], 0
    jne     .tp_ret
    mov     byte [rdi + r13], 1
    movsxd  rax, r9d
    mov     [rsi + rax*4], r13d
    inc     r9d
.tp_ret:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits