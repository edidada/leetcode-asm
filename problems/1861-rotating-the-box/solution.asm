; LeetCode 1861. Rotating the Box
; char** rotateTheBox(char** box, int boxSize, int* boxColSize, int* returnSize, int** returnColumnSizes)
;
; 每列模拟石头下落（遇 '*' 停住），再整体顺时针旋转 90 度。

section .bss
buf61:  resb 500*502
col61:  resb 500
siz61:  resd 500
ptr61:  resq 500

section .text
global rotateTheBox
rotateTheBox:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15

    mov     rbx, rdi                 ; box
    mov     r12d, esi                ; m = 行
    mov     eax, [rdx]               ; n = 列
    mov     r13d, eax
    mov     r14, rcx                 ; returnSize
    mov     r15, r8                  ; returnColumnSizes

    mov     [r14], r13d              ; 新行数 = n
    lea     rax, [rel siz61]
    mov     [r15], rax
    xor     ecx, ecx
.cs:
    cmp     ecx, r13d
    jge     .csd
    movsxd  rdx, ecx
    mov     [rax + rdx*4], r12d      ; 新列数 = m
    inc     ecx
    jmp     .cs
.csd:
    ; 清空输出（按 m+1 跨度，末位放 NUL）
    lea     r8, [rel buf61]
    mov     eax, r13d
    mov     ecx, r12d
    inc     ecx
    imul    eax, ecx
    mov     r9d, eax
    xor     ecx, ecx
.ini:
    cmp     ecx, r9d
    jge     .inid
    movsxd  rdx, ecx
    mov     byte [r8 + rdx], '.'
    inc     ecx
    jmp     .ini
.inid:
    xor     ecx, ecx                 ; 列号 c
.col:
    cmp     ecx, r13d
    jge     .cold
    ; 清空临时列
    lea     r9, [rel col61]
    xor     edx, edx
.cc:
    cmp     edx, r12d
    jge     .ccd
    movsxd  rax, edx
    mov     byte [r9 + rax], '.'
    inc     edx
    jmp     .cc
.ccd:
    ; 从下往上模拟：p 指向当前可放石头的行
    mov     r10d, r12d
    dec     r10d                     ; p = m-1
    mov     edx, r12d
    dec     edx                      ; r = m-1
.sc:
    test    edx, edx
    js      .scd
    movsxd  rax, edx
    mov     r11, [rbx + rax*8]       ; 行指针
    movsxd  rax, ecx
    movzx   r8d, byte [r11 + rax]    ; box[r][c]
    cmp     r8d, '#'
    jne     .notstone
    movsxd  rax, r10d
    mov     byte [r9 + rax], '#'
    dec     r10d
    jmp     .nextr
.notstone:
    cmp     r8d, '*'
    jne     .nextr
    movsxd  rax, edx
    mov     byte [r9 + rax], '*'
    mov     r10d, edx
    dec     r10d
.nextr:
    dec     edx
    jmp     .sc
.scd:
    ; 旋转写入：out[c][m-1-r] = colbuf[r]
    lea     r8, [rel buf61]
    mov     eax, ecx
    mov     edx, r12d
    inc     edx
    imul    eax, edx
    cdqe
    lea     r11, [r8 + rax]          ; 输出行 c 的起点
    xor     edx, edx
.wr:
    cmp     edx, r12d
    jge     .wrd
    movsxd  rax, edx
    movzx   r8d, byte [r9 + rax]     ; colbuf[r]
    mov     eax, r12d
    dec     eax
    sub     eax, edx                 ; m-1-r
    cdqe
    mov     [r11 + rax], r8b
    inc     edx
    jmp     .wr
.wrd:
    movsxd  rax, r12d
    mov     byte [r11 + rax], 0      ; 行尾 NUL
    inc     ecx
    jmp     .col
.cold:
    lea     r9, [rel ptr61]
    lea     r8, [rel buf61]
    xor     ecx, ecx
.ptr:
    cmp     ecx, r13d
    jge     .ptrd
    mov     eax, ecx
    mov     edx, r12d
    inc     edx
    imul    eax, edx
    cdqe
    lea     rdx, [r8 + rax]
    movsxd  rax, ecx
    mov     [r9 + rax*8], rdx
    inc     ecx
    jmp     .ptr
.ptrd:
    lea     rax, [rel ptr61]
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
