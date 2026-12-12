; LeetCode 764. Largest Plus Sign
; int orderOfLargestPlusSign(int n, int **mines, int minesSize, int *minesColSize)
;
; 单数组做法：val 初始为 1，雷格置 0。
; 1) 逐行从左累加连续空格长度 -> val = 左侧臂长
; 2) 逐行从右扫，维护当前连续空格计数 r，val = min(val, r) -> 水平臂长
; 3) 逐列从上扫，维护计数，val = min(val, c)
; 4) 逐列从下扫，val = min(val, b)
; 因为 min 不会把空格变成 0，后续扫描的"是否雷"判断始终成立。全局最大即答案。
;
; System V AMD64 ABI: rdi = n, rsi = mines, edx = minesSize, rcx = minesColSize

default rel
%define NMAX 500

section .bss
align 4
ps_val: resd NMAX*NMAX

section .text
global orderOfLargestPlusSign
orderOfLargestPlusSign:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15

    mov     r12d, edi               ; n
    mov     r13d, edx               ; 雷数
    mov     r14, rsi                ; mines
    lea     rbx, [rel ps_val]
    mov     eax, r12d
    imul    eax, r12d
    mov     r15d, eax               ; n*n

    mov     rdi, rbx
    mov     eax, 1
    mov     ecx, r15d
    rep     stosd

    xor     ecx, ecx
.mines:
    cmp     ecx, r13d
    jge     .pass_a
    movsxd  rax, ecx
    mov     rsi, [r14 + rax*8]
    mov     eax, [rsi]
    imul    eax, r12d
    add     eax, [rsi + 4]
    mov     dword [rbx + rax*4], 0
    inc     ecx
    jmp     .mines

; ---------- A: 行内从左累加 ----------
.pass_a:
    xor     r8d, r8d
.pa_row:
    cmp     r8d, r12d
    jge     .pass_b
    mov     eax, r8d
    imul    eax, r12d
    inc     eax
    mov     ecx, 1
.pa_col:
    cmp     ecx, r12d
    jge     .pa_next
    movsxd  rdx, eax
    cmp     dword [rbx + rdx*4], 0
    je      .pa_skip
    mov     esi, [rbx + rdx*4 - 4]
    inc     esi
    mov     [rbx + rdx*4], esi
.pa_skip:
    inc     eax
    inc     ecx
    jmp     .pa_col
.pa_next:
    inc     r8d
    jmp     .pa_row

; ---------- B: 行内从右扫，取 min ----------
.pass_b:
    xor     r8d, r8d
.pb_row:
    cmp     r8d, r12d
    jge     .pass_c
    mov     eax, r8d
    imul    eax, r12d
    add     eax, r12d
    dec     eax
    xor     ebp, ebp                ; 右侧连续空格计数
    xor     ecx, ecx
.pb_col:
    cmp     ecx, r12d
    jge     .pb_next
    movsxd  rdx, eax
    cmp     dword [rbx + rdx*4], 0
    jne     .pb_free
    xor     ebp, ebp
    jmp     .pb_skip
.pb_free:
    inc     ebp
    cmp     ebp, [rbx + rdx*4]
    jge     .pb_skip
    mov     [rbx + rdx*4], ebp
.pb_skip:
    dec     eax
    inc     ecx
    jmp     .pb_col
.pb_next:
    inc     r8d
    jmp     .pb_row

; ---------- C: 列内从上扫 ----------
.pass_c:
    xor     r8d, r8d                ; 列号
.pc_col:
    cmp     r8d, r12d
    jge     .pass_d
    mov     eax, r8d                ; idx = 0*n + j
    xor     ebp, ebp
    xor     ecx, ecx
.pc_row:
    cmp     ecx, r12d
    jge     .pc_next
    movsxd  rdx, eax
    cmp     dword [rbx + rdx*4], 0
    jne     .pc_free
    xor     ebp, ebp
    jmp     .pc_skip
.pc_free:
    inc     ebp
    cmp     ebp, [rbx + rdx*4]
    jge     .pc_skip
    mov     [rbx + rdx*4], ebp
.pc_skip:
    add     eax, r12d
    inc     ecx
    jmp     .pc_row
.pc_next:
    inc     r8d
    jmp     .pc_col

; ---------- D: 列内从下扫 ----------
.pass_d:
    xor     r8d, r8d
.pd_col:
    cmp     r8d, r12d
    jge     .max
    mov     eax, r12d
    sub     eax, 1
    imul    eax, r12d
    add     eax, r8d
    xor     ebp, ebp
    xor     ecx, ecx
.pd_row:
    cmp     ecx, r12d
    jge     .pd_next
    movsxd  rdx, eax
    cmp     dword [rbx + rdx*4], 0
    jne     .pd_free
    xor     ebp, ebp
    jmp     .pd_skip
.pd_free:
    inc     ebp
    cmp     ebp, [rbx + rdx*4]
    jge     .pd_skip
    mov     [rbx + rdx*4], ebp
.pd_skip:
    sub     eax, r12d
    inc     ecx
    jmp     .pd_row
.pd_next:
    inc     r8d
    jmp     .pd_col

.max:
    xor     eax, eax
    xor     ecx, ecx
.mloop:
    cmp     ecx, r15d
    jge     .done
    mov     edx, [rbx + rcx*4]
    cmp     edx, eax
    jle     .mnext
    mov     eax, edx
.mnext:
    inc     ecx
    jmp     .mloop
.done:
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits