; LeetCode 1886. Determine Whether Matrix Can Be Obtained By Rotation
; bool findRotation(int **mat, int matSize, int *matColSize,
;                   int **target, int targetSize, int *targetColSize)
; 依次比较原矩阵与旋转 90/180/270 度后的形态，每次比较后在原地顺时针旋转 90 度。

default rel

section .text
global findRotation
findRotation:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    mov     r12, rdi                ; mat
    mov     r13d, esi               ; n
    mov     r14, rcx                ; target
    xor     ebp, ebp                ; 已尝试次数
.try:
    mov     rdi, r12
    mov     esi, r13d
    mov     rdx, r14
    call    cmp1886
    test    eax, eax
    jnz     .yes
    inc     ebp
    cmp     ebp, 4
    jge     .no
    mov     rdi, r12
    mov     esi, r13d
    call    rot1886
    jmp     .try
.yes:
    mov     eax, 1
    jmp     .out
.no:
    xor     eax, eax
.out:
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

; cmp1886(rdi=mat, esi=n, rdx=target) -> eax = 1 相等
cmp1886:
    xor     ecx, ecx
.row:
    cmp     ecx, esi
    jge     .eq
    mov     r8, [rdi+rcx*8]
    mov     r9, [rdx+rcx*8]
    xor     r10d, r10d
.col:
    cmp     r10d, esi
    jge     .nextrow
    mov     eax, [r8+r10*4]
    cmp     eax, [r9+r10*4]
    jne     .ne
    inc     r10d
    jmp     .col
.nextrow:
    inc     ecx
    jmp     .row
.eq:
    mov     eax, 1
    ret
.ne:
    xor     eax, eax
    ret

; rot1886(rdi=mat, esi=n) 原地顺时针 90 度
rot1886:
    push    rbx
    push    rbp
    xor     ecx, ecx                ; i
.oi:
    mov     eax, esi
    shr     eax, 1
    cmp     ecx, eax
    jge     .done
    mov     r8d, ecx                ; j = i
.oj:
    mov     eax, esi
    sub     eax, 2
    sub     eax, ecx
    cmp     r8d, eax
    jg      .nexti
    ; 四个位置轮转
    mov     r9, [rdi+rcx*8]
    mov     r10d, [r9+r8*4]         ; tmp = m[i][j]
    ; m[i][j] = m[n-1-j][i]
    mov     eax, esi
    dec     eax
    sub     eax, r8d                ; n-1-j
    mov     r11, [rdi+rax*8]
    mov     edx, [r11+rcx*4]
    mov     [r9+r8*4], edx
    ; m[n-1-j][i] = m[n-1-i][n-1-j]
    mov     eax, esi
    dec     eax
    sub     eax, ecx                ; n-1-i
    mov     rbx, [rdi+rax*8]
    mov     edx, esi
    dec     edx
    sub     edx, r8d
    mov     ebp, [rbx+rdx*4]
    mov     eax, esi
    dec     eax
    sub     eax, r8d
    mov     r11, [rdi+rax*8]
    mov     [r11+rcx*4], ebp
    ; m[n-1-i][n-1-j] = m[j][n-1-i]
    mov     rax, [rdi+r8*8]
    mov     edx, esi
    dec     edx
    sub     edx, ecx
    mov     ebp, [rax+rdx*4]
    mov     eax, esi
    dec     eax
    sub     eax, ecx
    mov     rbx, [rdi+rax*8]
    mov     edx, esi
    dec     edx
    sub     edx, r8d
    mov     [rbx+rdx*4], ebp
    ; m[j][n-1-i] = tmp
    mov     rax, [rdi+r8*8]
    mov     edx, esi
    dec     edx
    sub     edx, ecx
    mov     [rax+rdx*4], r10d
    inc     r8d
    jmp     .oj
.nexti:
    inc     ecx
    jmp     .oi
.done:
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits