; LeetCode 3259. Maximum Energy Boost From Two Drinks
; long long maxEnergyBoost(int *energyDrinkA, int aSize, int *energyDrinkB, int bSize)
; 设 A[i] 为“第 i 小时之后处于 A 计划”的最大能量，B[i] 同理。
; 切换饮料需要空出一小时，因此：
;   A[i] = max(A[i-1] + energyDrinkA[i], B[i-1])
;   B[i] = max(B[i-1] + energyDrinkB[i], A[i-1])
; 第二个分支表示切换时这一小时作为“净化”不获取能量。
;
; System V AMD64 ABI: rdi = energyDrinkA, esi = aSize,
;                     rdx = energyDrinkB, ecx = bSize

default rel

section .bss
align 8
e_dpA:
    resq 100005
e_dpB:
    resq 100005

section .text
global maxEnergyBoost
maxEnergyBoost:
    push    r12
    push    r13
    push    r14

    mov     r12, rdi                ; A
    mov     r13, rdx                ; B
    mov     r14d, esi               ; n
    test    r14d, r14d
    jle     .zero

    ; 清空静态数组
    lea     rdi, [rel e_dpA]
    xor     eax, eax
    mov     ecx, r14d
    rep     stosq
    lea     rdi, [rel e_dpB]
    mov     ecx, r14d
    xor     eax, eax
    rep     stosq

    movsxd  rax, dword [r12]
    lea     rsi, [rel e_dpA]
    mov     qword [rsi], rax
    movsxd  rax, dword [r13]
    lea     rdi, [rel e_dpB]
    mov     qword [rdi], rax

    mov     ecx, 1
.loop:
    cmp     ecx, r14d
    jge     .answer
    lea     rsi, [rel e_dpA]
    lea     rdi, [rel e_dpB]

    mov     rax, qword [rsi + rcx*8 - 8]    ; old A
    mov     rdx, qword [rdi + rcx*8 - 8]    ; old B

    ; newA = max(oldA + a[i], oldB)
    movsxd  r8, dword [r12 + rcx*4]
    add     r8, rax
    cmp     rdx, r8
    cmovg   r8, rdx

    ; newB = max(oldB + b[i], oldA)
    movsxd  r9, dword [r13 + rcx*4]
    add     r9, rdx
    cmp     rax, r9
    cmovg   r9, rax

    mov     qword [rsi + rcx*8], r8
    mov     qword [rdi + rcx*8], r9

    inc     ecx
    jmp     .loop

.answer:
    lea     rsi, [rel e_dpA]
    lea     rdi, [rel e_dpB]
    mov     edx, r14d
    dec     edx
    mov     rax, qword [rsi + rdx*8]
    mov     rcx, qword [rdi + rdx*8]
    cmp     rcx, rax
    cmovg   rax, rcx
    jmp     .ret

.zero:
    xor     eax, eax
.ret:
    pop     r14
    pop     r13
    pop     r12
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
