; LeetCode 1886. Determine Whether Matrix Can Be Rotated
; bool findRotation(int **mat, int matSize, int *matColSize,
;                   int **target, int targetSize, int *targetColSize)
; 依次检查 mat 顺时针旋转 0、90、180、270 度后是否等于 target。
; 旋转后的 result[i][j] 与原矩阵对应关系：
;   90 度:  mat[n-1-j][i]
;   180 度: mat[n-1-i][n-1-j]
;   270 度: mat[j][n-1-i]
;
; System V AMD64 ABI: rdi = mat, esi = matSize, rdx = matColSize,
;                     rcx = target, r8d = targetSize, r9 = targetColSize

default rel

section .text

; 检查 mat 旋转 k 次后是否等于 target
; rdi = mat, rsi = target, edx = n, ecx = k，返回 eax = 0/1
check_rotation:
    push    rbx
    mov     ebx, ecx                ; 保存旋转次数
    xor     r8d, r8d                ; i
.row:
    cmp     r8d, edx
    jge     .yes
    mov     r10, [rsi + r8*8]       ; target 第 i 行
    xor     r9d, r9d                ; j
.col:
    cmp     r9d, edx
    jge     .next_row
    cmp     ebx, 0
    je      .rot0
    cmp     ebx, 1
    je      .rot1
    cmp     ebx, 2
    je      .rot2
    ; 270 度: (si, sj) = (j, n-1-i)
    mov     eax, r9d
    lea     ecx, [rdx - 1]
    sub     ecx, r8d
    jmp     .compare
.rot0:
    mov     eax, r8d
    mov     ecx, r9d
    jmp     .compare
.rot1:
    lea     eax, [rdx - 1]
    sub     eax, r9d
    mov     ecx, r8d
    jmp     .compare
.rot2:
    lea     eax, [rdx - 1]
    sub     eax, r8d
    lea     ecx, [rdx - 1]
    sub     ecx, r9d
.compare:
    mov     r11, [rdi + rax*8]      ; mat 源行
    mov     eax, [r11 + rcx*4]
    cmp     eax, [r10 + r9*4]
    jne     .no
    inc     r9d
    jmp     .col
.next_row:
    inc     r8d
    jmp     .row
.yes:
    mov     eax, 1
    pop     rbx
    ret
.no:
    xor     eax, eax
    pop     rbx
    ret

global findRotation
findRotation:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15

    mov     r12, rdi                ; mat
    mov     r13, rcx                ; target
    mov     r15d, [rdx]             ; n = matColSize[0]
    xor     ebx, ebx                ; 旋转次数

.try:
    cmp     ebx, 4
    jge     .false
    mov     rdi, r12
    mov     rsi, r13
    mov     edx, r15d
    mov     ecx, ebx
    call    check_rotation
    test    eax, eax
    jnz     .true
    inc     ebx
    jmp     .try

.true:
    mov     eax, 1
    jmp     .ret
.false:
    xor     eax, eax
.ret:
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
