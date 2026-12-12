; LeetCode 885. Spiral Matrix III
; int** spiralMatrixIII(int rows, int cols, int rStart, int cStart, int* returnSize, int** returnColumnSizes)
;
; 螺旋走格子：步长按 1,1,2,2,3,3... 递增，每段结束换方向；落在网格内的点按序收集。

%define MAXP 10000

section .bss
align 4
pts:   resd MAXP * 2
ptrs:  resq MAXP
colsz: resd MAXP

section .text
; addpt：ebp=计数，r14=r，r15=c；越界则忽略
addpt:
    cmp     r14d, 0
    jl      .ret
    cmp     r14d, r12d
    jge     .ret
    cmp     r15d, 0
    jl      .ret
    cmp     r15d, r13d
    jge     .ret
    mov     eax, ebp
    shl     eax, 1
    lea     rcx, [rel pts]
    movsxd  rdx, eax
    mov     [rcx + rdx*4], r14d
    mov     [rcx + rdx*4 + 4], r15d
    lea     rcx, [rel ptrs]
    movsxd  rdx, ebp
    lea     r8, [rel pts]
    mov     eax, ebp
    shl     eax, 1
    movsxd  rax, eax
    lea     rax, [r8 + rax*4]
    mov     [rcx + rdx*8], rax
    inc     ebp
.ret:
    ret

global spiralMatrixIII
spiralMatrixIII:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 24

    mov     r12d, edi          ; rows
    mov     r13d, esi          ; cols
    mov     r14d, edx          ; r
    mov     r15d, ecx          ; c
    mov     rbx, r8            ; returnSize
    mov     [rsp + 8], r9      ; returnColumnSizes

    mov     eax, r12d
    imul    eax, r13d
    mov     [rsp], eax         ; 总点数

    xor     ebp, ebp
    call    addpt
    cmp     ebp, [rsp]
    jge     .done

    xor     r9d, r9d           ; 方向 0 东 1 南 2 西 3 北
    mov     r10d, 1            ; 段长
    xor     r11d, r11d         ; 已走段数
.outer:
    mov     [rsp + 16], r10d   ; 本段剩余步数
.inner:
    cmp     r9d, 0
    je      .east
    cmp     r9d, 1
    je      .south
    cmp     r9d, 2
    je      .west
    dec     r14d               ; 北
    jmp     .move
.east:
    inc     r15d
    jmp     .move
.south:
    inc     r14d
    jmp     .move
.west:
    dec     r15d
.move:
    call    addpt
    cmp     ebp, [rsp]
    jge     .done
    dec     dword [rsp + 16]
    jnz     .inner
    inc     r9d
    and     r9d, 3
    inc     r11d
    test    r11d, 1
    jnz     .outer
    inc     r10d
    jmp     .outer
.done:
    mov     [rbx], ebp
    lea     rax, [rel colsz]
    xor     ecx, ecx
.cs:
    cmp     ecx, ebp
    jge     .csd
    mov     dword [rax + rcx*4], 2
    inc     ecx
    jmp     .cs
.csd:
    mov     rdx, [rsp + 8]
    mov     [rdx], rax
    lea     rax, [rel ptrs]
    add     rsp, 24
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits