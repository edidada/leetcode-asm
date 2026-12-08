; LeetCode 3546. Equal Sum Grid Partition I
; bool canPartitionGrid(int **grid, int gridSize, int *gridColSize)
; 总和为奇数时不可能。枚举水平/竖直切线，判断一侧之和是否为总和的一半。
;
; System V AMD64 ABI:
;   rdi = grid, esi = gridSize, rdx = gridColSize

default rel

section .text
global canPartitionGrid
canPartitionGrid:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15

    mov     r12, rdi                ; grid
    mov     r13d, esi               ; m
    mov     r14, rdx                ; colSize
    mov     r15d, [r14]             ; n

    ; 总和
    xor     r8, r8
    xor     ecx, ecx
.sum_row:
    cmp     ecx, r13d
    jge     .sum_done
    movsxd  rax, ecx
    mov     r9, [r12 + rax*8]
    xor     edx, edx
.sum_col:
    cmp     edx, r15d
    jge     .sum_next
    movsxd  r10, edx
    movsxd  r11, dword [r9 + r10*4]
    add     r8, r11
    inc     edx
    jmp     .sum_col
.sum_next:
    inc     ecx
    jmp     .sum_row
.sum_done:
    test    r8, 1
    jnz     .false

    ; 水平切割
    xor     r9, r9                  ; pre
    xor     ecx, ecx
.h_row:
    cmp     ecx, r13d
    jge     .v_start
    movsxd  rax, ecx
    mov     r10, [r12 + rax*8]
    xor     edx, edx
.h_sum:
    cmp     edx, r15d
    jge     .h_check
    movsxd  r11, edx
    movsxd  r11, dword [r10 + r11*4]
    add     r9, r11
    inc     edx
    jmp     .h_sum
.h_check:
    lea     r11, [r9 + r9]
    cmp     r11, r8
    jne     .h_next
    lea     eax, [rcx + 1]
    cmp     eax, r13d
    jge     .h_next
    mov     eax, 1
    jmp     .ret
.h_next:
    inc     ecx
    jmp     .h_row

    ; 竖直切割
.v_start:
    xor     r9, r9
    xor     ecx, ecx
.v_col:
    cmp     ecx, r15d
    jge     .false
    xor     edx, edx
.v_sum:
    cmp     edx, r13d
    jge     .v_check
    movsxd  rax, edx
    mov     r10, [r12 + rax*8]
    movsxd  r11, ecx
    movsxd  r11, dword [r10 + r11*4]
    add     r9, r11
    inc     edx
    jmp     .v_sum
.v_check:
    lea     r11, [r9 + r9]
    cmp     r11, r8
    jne     .v_next
    lea     eax, [rcx + 1]
    cmp     eax, r15d
    jge     .v_next
    mov     eax, 1
    jmp     .ret
.v_next:
    inc     ecx
    jmp     .v_col

.false:
    xor     eax, eax
.ret:
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
