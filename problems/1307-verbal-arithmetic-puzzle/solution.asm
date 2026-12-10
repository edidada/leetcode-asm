; LeetCode 1307. Verbal Arithmetic Puzzle
; bool isSolvable(char** words, int wordsSize, char* result)
;
; 给每个字母一个十进制权重（按位权在加数里加、在结果里减），
; 问题变成找互不相同的数字使 Σ coeff[c]*digit[c] == 0。
; 字母按 |coeff| 降序做 DFS，用「剩余权重*9」剪枝。

section .bss
align 16
coef13: resd 12
lead13: resd 12
co27:   resd 26
ld27:   resd 26
m13:    resd 1

section .rodata
pow10: dq 1, 10, 100, 1000, 10000, 100000, 1000000, 10000000

section .text
; edi = 序号, esi = 已用数字掩码, edx = 当前累加值 => eax = 是否可行
dfs13:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 8
    mov     r12d, edi
    mov     r13d, esi
    mov     r14d, edx

    mov     eax, [rel m13]
    cmp     r12d, eax
    jne     .go
    xor     eax, eax
    test    r14d, r14d
    sete    al
    jmp     .ret
.go:
    ; 剪枝：|acc| 不能超过 剩余 |coef| 之和 * 9
    xor     ecx, ecx
    mov     r9d, r12d
.sum:
    cmp     r9d, [rel m13]
    jge     .sumd
    lea     r8, [rel coef13]
    mov     r10d, [r8 + r9*4]
    mov     eax, r10d
    sar     eax, 31
    xor     r10d, eax
    sub     r10d, eax
    add     ecx, r10d
    inc     r9d
    jmp     .sum
.sumd:
    imul    ecx, ecx, 9
    mov     eax, r14d
    mov     r10d, eax
    sar     r10d, 31
    xor     eax, r10d
    sub     eax, r10d
    cmp     eax, ecx
    jg      .false_ret

    xor     ebx, ebx
.dl:
    cmp     ebx, 10
    jge     .false_ret
    bt      r13d, ebx
    jc      .dln
    lea     r8, [rel lead13]
    mov     eax, [r8 + r12*4]
    test    eax, eax
    jz      .okz
    test    ebx, ebx
    jz      .dln
.okz:
    lea     r8, [rel coef13]
    mov     eax, [r8 + r12*4]
    imul    eax, ebx
    add     eax, r14d
    lea     edi, [r12d + 1]
    mov     esi, r13d
    bts     esi, ebx
    mov     edx, eax
    call    dfs13
    test    eax, eax
    jnz     .true_ret
.dln:
    inc     ebx
    jmp     .dl
.true_ret:
    mov     eax, 1
    jmp     .ret
.false_ret:
    xor     eax, eax
.ret:
    add     rsp, 8
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

global isSolvable
isSolvable:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 40

    mov     rbx, rdi
    mov     r12d, esi
    mov     r14, rdx

    lea     rdi, [rel co27]
    mov     ecx, 52
    xor     eax, eax
    rep stosd

    ; ---- 加数权重 ----
    xor     r13d, r13d
.wl:
    cmp     r13d, r12d
    jge     .rd
    mov     r15, [rbx + r13*8]
    xor     r8d, r8d
.wlen:
    cmp     byte [r15 + r8], 0
    je      .wd
    inc     r8d
    jmp     .wlen
.wd:
    cmp     r8d, 1
    jle     .wp0
    movzx   eax, byte [r15]
    sub     eax, 'A'
    lea     rdi, [rel ld27]
    mov     dword [rdi + rax*4], 1
.wp0:
    xor     ecx, ecx
.wp:
    cmp     ecx, r8d
    jge     .wn
    mov     eax, r8d
    dec     eax
    sub     eax, ecx
    movzx   edx, byte [r15 + rcx]
    sub     edx, 'A'
    lea     rdi, [rel pow10]
    mov     rdi, [rdi + rax*8]
    lea     rsi, [rel co27]
    mov     eax, [rsi + rdx*4]
    add     eax, edi
    mov     [rsi + rdx*4], eax
    inc     ecx
    jmp     .wp
.wn:
    inc     r13d
    jmp     .wl

    ; ---- 结果权重 ----
.rd:
    mov     r15, r14
    xor     r8d, r8d
.rlen:
    cmp     byte [r15 + r8], 0
    je      .rd2
    inc     r8d
    jmp     .rlen
.rd2:
    cmp     r8d, 1
    jle     .rp0
    movzx   eax, byte [r15]
    sub     eax, 'A'
    lea     rdi, [rel ld27]
    mov     dword [rdi + rax*4], 1
.rp0:
    xor     ecx, ecx
.rp:
    cmp     ecx, r8d
    jge     .rn
    mov     eax, r8d
    dec     eax
    sub     eax, ecx
    movzx   edx, byte [r15 + rcx]
    sub     edx, 'A'
    lea     rdi, [rel pow10]
    mov     rdi, [rdi + rax*8]
    lea     rsi, [rel co27]
    mov     eax, [rsi + rdx*4]
    sub     eax, edi
    mov     [rsi + rdx*4], eax
    inc     ecx
    jmp     .rp

    ; ---- 收集非零系数 ----
.rn:
    xor     r13d, r13d
    xor     r12d, r12d
.bc:
    cmp     r13d, 26
    jge     .bcd
    lea     rdi, [rel co27]
    mov     eax, [rdi + r13*4]
    test    eax, eax
    jz      .bcn
    lea     rdi, [rel coef13]
    mov     [rdi + r12*4], eax
    lea     rdi, [rel ld27]
    mov     eax, [rdi + r13*4]
    lea     rdi, [rel lead13]
    mov     [rdi + r12*4], eax
    inc     r12d
.bcn:
    inc     r13d
    jmp     .bc
.bcd:
    mov     [rel m13], r12d
    cmp     r12d, 10
    jle     .srt
    xor     eax, eax
    jmp     .ret

    ; ---- 选择排序：|coef| 降序 ----
.srt:
    xor     ecx, ecx
.o1:
    cmp     ecx, r12d
    jge     .sd
    mov     edx, ecx
    mov     r8d, ecx
    inc     r8d
.o2:
    cmp     r8d, r12d
    jge     .o2d
    lea     rdi, [rel coef13]
    mov     eax, [rdi + rdx*4]
    mov     r9d, eax
    sar     r9d, 31
    xor     eax, r9d
    sub     eax, r9d
    mov     r10d, [rdi + r8*4]
    mov     r11d, r10d
    sar     r11d, 31
    xor     r10d, r11d
    sub     r10d, r11d
    cmp     r10d, eax
    jle     .o2n
    mov     edx, r8d
.o2n:
    inc     r8d
    jmp     .o2
.o2d:
    cmp     edx, ecx
    je      .o1n
    lea     rdi, [rel coef13]
    mov     eax, [rdi + rcx*4]
    mov     r8d, [rdi + rdx*4]
    mov     [rdi + rcx*4], r8d
    mov     [rdi + rdx*4], eax
    lea     rdi, [rel lead13]
    mov     eax, [rdi + rcx*4]
    mov     r8d, [rdi + rdx*4]
    mov     [rdi + rcx*4], r8d
    mov     [rdi + rdx*4], eax
.o1n:
    inc     ecx
    jmp     .o1

.sd:
    test    r12d, r12d
    jnz     .dfs
    mov     eax, 1
    jmp     .ret
.dfs:
    xor     edi, edi
    xor     esi, esi
    xor     edx, edx
    call    dfs13
.ret:
    add     rsp, 40
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits