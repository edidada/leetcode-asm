; LeetCode 3195. Find the Minimum Area to Cover All Ones I
; int minimumArea(int **grid, int gridSize, int *gridColSize)
; 遍历所有格子，记录所有 1 的最小/最大行号与列号，返回包围盒面积。

default rel

section .text
global minimumArea
minimumArea:
    push    rbx
    push    r12
    mov     rbx, rdi                ; grid
    mov     r12, rdx                ; gridColSize
    xor     ecx, ecx                ; 行
    mov     r8d, 0x7fffffff         ; minRow
    mov     r9d, -1                 ; maxRow
    mov     r10d, 0x7fffffff        ; minCol
    mov     r11d, -1                ; maxCol
.rowloop:
    cmp     ecx, esi
    jge     .done
    mov     rax, qword [rbx + rcx * 8]
    mov     edx, dword [r12 + rcx * 4]
    xor     edi, edi                ; 列
.colloop:
    cmp     edi, edx
    jge     .nextrow
    cmp     dword [rax + rdi * 4], 1
    jne     .nextcol
    cmp     ecx, r8d
    jge     .skip_minr
    mov     r8d, ecx
.skip_minr:
    cmp     ecx, r9d
    jle     .skip_maxr
    mov     r9d, ecx
.skip_maxr:
    cmp     edi, r10d
    jge     .skip_minc
    mov     r10d, edi
.skip_minc:
    cmp     edi, r11d
    jle     .skip_maxc
    mov     r11d, edi
.skip_maxc:
.nextcol:
    inc     edi
    jmp     .colloop
.nextrow:
    inc     ecx
    jmp     .rowloop
.done:
    cmp     r9d, 0
    jl      .empty
    mov     eax, r9d
    sub     eax, r8d
    inc     eax
    mov     edx, r11d
    sub     edx, r10d
    inc     edx
    imul    eax, edx
    jmp     .ret
.empty:
    xor     eax, eax
.ret:
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
