; LeetCode 794. Valid Tic-Tac-Toe State
; bool validTicTacToe(char** board, int boardSize, int* boardColSize)
;
; 规则：X 先手；X 赢时 X = O+1；O 赢时 X = O；不可能双方同时赢。

section .rodata
lines:  db 0,1,2, 3,4,5, 6,7,8, 0,3,6, 1,4,7, 2,5,8, 0,4,8, 2,4,6

section .bss
cl9:    resb 9
g_x:    resd 1
g_o:    resd 1
g_xw:   resd 1
g_ow:   resd 1

section .text
global validTicTacToe
validTicTacToe:
    mov     r8, [rdi]
    mov     r9, [rdi + 8]
    mov     r10, [rdi + 16]
    lea     r11, [rel cl9]
    mov     al, [r8]
    mov     [r11], al
    mov     al, [r8 + 1]
    mov     [r11 + 1], al
    mov     al, [r8 + 2]
    mov     [r11 + 2], al
    mov     al, [r9]
    mov     [r11 + 3], al
    mov     al, [r9 + 1]
    mov     [r11 + 4], al
    mov     al, [r9 + 2]
    mov     [r11 + 5], al
    mov     al, [r10]
    mov     [r11 + 6], al
    mov     al, [r10 + 1]
    mov     [r11 + 7], al
    mov     al, [r10 + 2]
    mov     [r11 + 8], al

    ; 统计 X / O
    xor     ecx, ecx
    mov     dword [rel g_x], 0
    mov     dword [rel g_o], 0
.cnt:
    cmp     ecx, 9
    jge     .cnt_done
    movsxd  rax, ecx
    mov     al, [r11 + rax]
    cmp     al, 'X'
    jne     .c_o
    inc     dword [rel g_x]
    jmp     .c_n
.c_o:
    cmp     al, 'O'
    jne     .c_n
    inc     dword [rel g_o]
.c_n:
    inc     ecx
    jmp     .cnt
.cnt_done:
    ; 数量约束：X == O 或 X == O+1
    mov     eax, [rel g_x]
    mov     edx, [rel g_o]
    cmp     eax, edx
    je      .q_ok
    lea     ecx, [rdx + 1]
    cmp     eax, ecx
    jne     .no
.q_ok:
    ; 判断胜负
    mov     dword [rel g_xw], 0
    mov     dword [rel g_ow], 0
    lea     rsi, [rel lines]
    xor     ecx, ecx
.ll:
    cmp     ecx, 8
    jge     .ll_done
    movsxd  rax, ecx
    lea     rax, [rax + rax*2]
    movsxd  rax, eax
    movzx   edx, byte [rsi + rax]
    movzx   edi, byte [rsi + rax + 1]
    movzx   r8d, byte [rsi + rax + 2]
    movzx   edx, byte [r11 + rdx]
    movzx   edi, byte [r11 + rdi]
    movzx   r8d, byte [r11 + r8]
    cmp     edx, edi
    jne     .ln
    cmp     edx, r8d
    jne     .ln
    cmp     edx, 'X'
    jne     .lno
    mov     dword [rel g_xw], 1
    jmp     .ln
.lno:
    cmp     edx, 'O'
    jne     .ln
    mov     dword [rel g_ow], 1
.ln:
    inc     ecx
    jmp     .ll
.ll_done:
    mov     eax, [rel g_xw]
    mov     edx, [rel g_ow]
    test    eax, eax
    jz      .only_o
    test    edx, edx
    jnz     .no
    ; X 赢 -> X = O+1
    mov     eax, [rel g_x]
    mov     edx, [rel g_o]
    lea     ecx, [rdx + 1]
    cmp     eax, ecx
    jne     .no
    jmp     .yes
.only_o:
    test    edx, edx
    jz      .yes
    ; O 赢 -> X = O
    mov     eax, [rel g_x]
    mov     edx, [rel g_o]
    cmp     eax, edx
    jne     .no
.yes:
    mov     eax, 1
    ret
.no:
    xor     eax, eax
    ret

section .note.GNU-stack noalloc noexec nowrite progbits