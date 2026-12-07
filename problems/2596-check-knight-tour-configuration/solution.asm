; LeetCode 2596. Check Knight Tour Configuration
; bool checkValidGrid(int **grid, int gridSize, int *gridColSize)
; 记录每个数字所在的行列，然后按 0,1,2,... 的顺序检查相邻数字是否为马步。
;
; System V AMD64 ABI: rdi = grid, esi = gridSize, rdx = gridColSize

default rel

section .bss
align 4
kg_row: resd 4096
kg_col: resd 4096

section .text
global checkValidGrid
checkValidGrid:
    push    r12
    push    r13
    push    r14
    lea     r12, [rel kg_row]
    lea     r13, [rel kg_col]
    mov     r14d, esi
    imul    r14d, esi                ; total = n * n

    xor     r8d, r8d                 ; row
.scan_row:
    cmp     r8d, esi
    jge     .scanned
    mov     rax, qword [rdi + r8*8]  ; grid[row]
    xor     r9d, r9d                 ; col
.scan_col:
    cmp     r9d, esi
    jge     .next_row
    mov     r10d, dword [rax + r9*4] ; value
    mov     dword [r12 + r10*4], r8d
    mov     dword [r13 + r10*4], r9d
    inc     r9d
    jmp     .scan_col
.next_row:
    inc     r8d
    jmp     .scan_row

.scanned:
    cmp     dword [r12], 0
    jne     .bad
    cmp     dword [r13], 0
    jne     .bad

    mov     ecx, 1                   ; 从数字 1 开始检查
.check:
    cmp     ecx, r14d
    jge     .good
    mov     eax, dword [r12 + rcx*4]
    mov     edx, dword [r12 + rcx*4 - 4]
    sub     eax, edx
    mov     edx, eax
    sar     edx, 31
    xor     eax, edx
    sub     eax, edx                 ; |drow|
    mov     r9d, eax

    mov     eax, dword [r13 + rcx*4]
    mov     edx, dword [r13 + rcx*4 - 4]
    sub     eax, edx
    mov     edx, eax
    sar     edx, 31
    xor     eax, edx
    sub     eax, edx                 ; |dcol|

    cmp     r9d, 1
    jne     .try_two
    cmp     eax, 2
    je      .next
.try_two:
    cmp     r9d, 2
    jne     .bad
    cmp     eax, 1
    jne     .bad
.next:
    inc     ecx
    jmp     .check

.good:
    mov     eax, 1
    jmp     .done
.bad:
    xor     eax, eax
.done:
    pop     r14
    pop     r13
    pop     r12
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
