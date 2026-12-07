; LeetCode 3127. Make a Square with the Same Color
; bool canMakeSquare(char **grid, int gridSize, int *gridColSize)
; 3x3 矩阵中枚举每个 2x2 方块，统计黑色格子数。
; 若某个 2x2 中黑色数不是 2（即最多只有 1 个异色格子），
; 则最多修改一次就能让四格同色。
;
; System V AMD64 ABI: rdi = grid, esi = gridSize, rdx = gridColSize, 返回值 al

default rel

section .text
global canMakeSquare
canMakeSquare:
    xor     r8d, r8d                ; 2x2 的左上角行
.rloop:
    cmp     r8d, 2
    jge     .no
    xor     r9d, r9d                ; 2x2 的左上角列
.cloop:
    cmp     r9d, 2
    jge     .next_r
    xor     r10d, r10d              ; 黑色格子数
    xor     ecx, ecx                ; dr
.dr:
    cmp     ecx, 2
    jge     .check
    lea     eax, [r8 + rcx]
    mov     rax, qword [rdi + rax*8]
    xor     edx, edx                ; dc
.dc:
    cmp     edx, 2
    jge     .dr_next
    lea     r11d, [r9 + rdx]
    cmp     byte [rax + r11], 'B'
    jne     .dc_next
    inc     r10d
.dc_next:
    inc     edx
    jmp     .dc
.dr_next:
    inc     ecx
    jmp     .dr
.check:
    cmp     r10d, 2
    je      .next_c
    mov     eax, 1
    ret
.next_c:
    inc     r9d
    jmp     .cloop
.next_r:
    inc     r8d
    jmp     .rloop
.no:
    xor     eax, eax
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
