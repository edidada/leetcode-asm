; LeetCode 3212. Count Submatrices With Equal Frequency of X and Y
; int numberOfSubmatrices(char **grid, int gridSize, int *gridColSize)
; 所有候选子矩阵都必须包含 (0,0)，因此只需统计从 (0,0) 到 (i,j) 的前缀。
; 逐行滚动维护列方向前缀：xp[j] 为 rows 0..i、cols 0..j 中 X 的数量，
; yp[j] 同理。若 xp[j] > 0 且 xp[j] == yp[j]，就多一个合法子矩阵。

default rel

section .bss
align 8
cs_xp:
    resd 1000
cs_yp:
    resd 1000

section .text
global numberOfSubmatrices
numberOfSubmatrices:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15

    mov     r8, rdi                 ; grid
    mov     r9d, esi                ; 行数
    mov     r10, rdx                ; gridColSize
    lea     r14, [rel cs_xp]
    lea     r15, [rel cs_yp]

    mov     rdi, r14
    mov     ecx, 1000
    xor     eax, eax
    rep stosd
    mov     rdi, r15
    mov     ecx, 1000
    xor     eax, eax
    rep stosd

    xor     esi, esi                ; 答案
    xor     r11d, r11d              ; 行
.rowloop:
    cmp     r11d, r9d
    jge     .done
    mov     rbx, qword [r8 + r11 * 8]
    mov     r12d, dword [r10 + r11 * 4] ; 本行列数
    xor     r13d, r13d              ; 本行 X 前缀
    xor     ebp, ebp                ; 本行 Y 前缀
    xor     ecx, ecx                ; 列
.colloop:
    cmp     ecx, r12d
    jge     .nextrow
    movzx   eax, byte [rbx + rcx]
    cmp     al, 'X'
    jne     .not_x
    inc     r13d
.not_x:
    cmp     al, 'Y'
    jne     .not_y
    inc     ebp
.not_y:
    mov     eax, dword [r14 + rcx * 4]
    add     eax, r13d
    mov     dword [r14 + rcx * 4], eax
    mov     edx, dword [r15 + rcx * 4]
    add     edx, ebp
    mov     dword [r15 + rcx * 4], edx
    test    eax, eax
    jle     .nextcol
    cmp     eax, edx
    jne     .nextcol
    inc     esi
.nextcol:
    inc     ecx
    jmp     .colloop
.nextrow:
    inc     r11d
    jmp     .rowloop
.done:
    mov     eax, esi
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
