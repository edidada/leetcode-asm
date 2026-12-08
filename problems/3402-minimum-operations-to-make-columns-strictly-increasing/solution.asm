; LeetCode 3402. Minimum Operations to Make Columns Strictly Increasing
; int minimumOperations(int **grid, int gridSize, int *gridColSize)
; 对每一列自上而下扫描：若当前值不大于上一行，就把它抬到 上一行 + 1，
; 累加增量即为该列的代价，所有列求和。
;
; System V AMD64 ABI: rdi = grid, esi = gridSize, rdx = gridColSize

default rel

section .text
global minimumOperations
minimumOperations:
    push    rbx
    push    r12
    push    r13
    mov     r12d, esi                   ; rows
    mov     r13d, dword [rdx]           ; cols
    xor     rax, rax                    ; 总操作数
    xor     r9d, r9d                    ; c
.col:
    cmp     r9d, r13d
    jge     .done
    mov     r10, qword [rdi]
    mov     ecx, dword [r10 + r9 * 4]   ; prev = grid[0][c]
    mov     r11d, 1
.row:
    cmp     r11d, r12d
    jge     .next_col
    mov     r10, qword [rdi + r11 * 8]
    mov     edx, dword [r10 + r9 * 4]   ; cur
    cmp     edx, ecx
    jg      .ok
    lea     ebx, [rcx + 1]              ; want = prev + 1
    mov     ecx, ebx
    sub     ebx, edx                    ; 需要增加的量
    movsxd  rbx, ebx
    add     rax, rbx
    jmp     .row_next
.ok:
    mov     ecx, edx
.row_next:
    inc     r11d
    jmp     .row
.next_col:
    inc     r9d
    jmp     .col
.done:
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
