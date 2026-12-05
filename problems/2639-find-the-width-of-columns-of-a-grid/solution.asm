; LeetCode 2639. Find the Width of Columns of a Grid
; int *findColumnWidth(int **grid, int gridSize, int *gridColSize, int *returnSize)
; 对每一列求所有数字显示宽度的最大值（负号计入一位）。
;
; System V AMD64 ABI: rdi = grid, esi = gridSize, rdx = gridColSize,
;                     rcx = returnSize, 返回值 rax 指向静态结果数组

default rel

section .rodata
align 4
ten:
    dd 10

section .bss
align 4
fcw_result:
    resd 100

section .text
global findColumnWidth
findColumnWidth:
    push    r12
    push    r13
    push    r14
    push    r15

    mov     r12, rdi                ; grid
    mov     r13d, esi               ; rows
    mov     r14, rdx                ; gridColSize
    mov     r15, rcx                ; returnSize

    mov     eax, dword [r14]        ; 列数
    mov     dword [r15], eax
    mov     r9d, eax                ; cols

    xor     r8d, r8d                ; 列下标
.col_loop:
    cmp     r8d, r9d
    jge     .done
    xor     r10d, r10d              ; 本列最大宽度
    xor     r11d, r11d              ; 行下标
.row_loop:
    cmp     r11d, r13d
    jge     .col_next
    mov     rax, qword [r12 + r11*8]
    mov     eax, dword [rax + r8*4]
    call    digit_width
    cmp     eax, r10d
    jle     .row_next
    mov     r10d, eax
.row_next:
    inc     r11d
    jmp     .row_loop

.col_next:
    lea     rax, [rel fcw_result]
    mov     dword [rax + r8*4], r10d
    inc     r8d
    jmp     .col_loop

.done:
    lea     rax, [rel fcw_result]
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    ret

; 输入 eax = 整数，输出 eax = 显示宽度
; 只破坏 eax、ecx、edx
digit_width:
    xor     ecx, ecx
    test    eax, eax
    jns     .positive
    neg     eax
    inc     ecx                     ; 负号占一位
.positive:
    inc     ecx                     ; 至少一位数字
.loop:
    cmp     eax, 10
    jl      .done
    xor     edx, edx
    div     dword [rel ten]
    inc     ecx
    jmp     .loop
.done:
    mov     eax, ecx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
