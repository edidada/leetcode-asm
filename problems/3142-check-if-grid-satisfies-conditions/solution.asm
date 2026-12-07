; LeetCode 3142. Check if Grid Satisfies Conditions
; bool satisfiesConditions(int **grid, int gridSize, int *gridColSize)
; 对每个格子检查：若下方存在则必须相等；若右方存在则必须不相等。
;
; System V AMD64 ABI: rdi = grid, esi = gridSize, rdx = gridColSize, 返回值 al

default rel

section .text
global satisfiesConditions
satisfiesConditions:
    mov     r8d, dword [rdx]        ; n = 列数
    xor     ecx, ecx                ; i = 行
.i:
    cmp     ecx, esi
    jge     .yes
    mov     r9, qword [rdi + rcx*8] ; 第 i 行
    xor     edx, edx                ; j = 列
.j:
    cmp     edx, r8d
    jge     .next_i
    mov     eax, dword [r9 + rdx*4]
    ; 与下方比较
    lea     r10d, [rcx + 1]
    cmp     r10d, esi
    jge     .right
    mov     r11, qword [rdi + r10*8]
    cmp     eax, dword [r11 + rdx*4]
    jne     .no
.right:
    ; 与右方比较
    lea     r11d, [rdx + 1]
    cmp     r11d, r8d
    jge     .next_j
    cmp     eax, dword [r9 + r11*4]
    je      .no
.next_j:
    inc     edx
    jmp     .j
.next_i:
    inc     ecx
    jmp     .i
.yes:
    mov     eax, 1
    ret
.no:
    xor     eax, eax
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
