; LeetCode 959. Regions Cut By Slashes
default rel
section .bss
mark959: resb 8192
stack959: resd 8192
section .text
global regionsBySlashes

; int regionsBySlashes(char **grid, int gridSize)
; 每个格子放大成 3x3，斜线落成对角线上的障碍，再数 4 连通块。
regionsBySlashes:
    push rbx
    push rbp
    push r12
    push r13
    push r14
    push r15
    sub rsp, 8
    mov r12, rdi
    mov r13d, esi              ; n
    lea r14d, [r13 + r13*2]    ; N = 3n
    ; 清空标记
    lea rdi, [rel mark959]
    xor eax, eax
    mov ecx, 8192
.clr:
    mov byte [rdi + rcx - 1], al
    loop .clr
    ; 铺障碍
    xor ebx, ebx               ; 行
.row:
    cmp ebx, r13d
    jge .count_init
    xor ebp, ebp               ; 列
.col:
    cmp ebp, r13d
    jge .row_next
    mov rax, [r12 + rbx*8]
    movzx eax, byte [rax + rbp]
    cmp al, '/'
    je .slash
    cmp al, 92
    je .backslash
    jmp .col_next
.slash:
    mov edx, ebx
    imul edx, 270              ; 3r*90
    lea edx, [rdx + rbp*2]
    add edx, ebp               ; 3c
    lea rdi, [rel mark959]
    mov byte [rdi + rdx + 2], 1   ; (0,2)
    mov byte [rdi + rdx + 91], 1  ; (1,1)
    mov byte [rdi + rdx + 182], 1 ; (2,0)
    jmp .col_next
.backslash:
    mov edx, ebx
    imul edx, 270
    lea edx, [rdx + rbp*2]
    add edx, ebp
    lea rdi, [rel mark959]
    mov byte [rdi + rdx], 1       ; (0,0)
    mov byte [rdi + rdx + 91], 1  ; (1,1)
    mov byte [rdi + rdx + 182], 1 ; (2,2)
.col_next:
    inc ebp
    jmp .col
.row_next:
    inc ebx
    jmp .row
.count_init:
    xor r15d, r15d             ; 连通块数
    xor ebx, ebx               ; 线性下标
.cell:
    mov eax, r14d
    imul eax, r14d
    cmp ebx, eax
    jge .done
    lea rdi, [rel mark959]
    cmp byte [rdi + rbx], 0
    jne .cell_next
    inc r15d
    mov byte [rdi + rbx], 2
    lea rsi, [rel stack959]
    mov [rsi], ebx
    mov ecx, 1
.dfs:
    test ecx, ecx
    jz .cell_next
    dec ecx
    mov eax, [rsi + rcx*4]
    xor edx, edx
    mov r10d, 90
    div r10d                   ; eax = 行, edx = 列
    mov r8d, eax
    mov r9d, edx
    ; 上
    test r8d, r8d
    jz .d_down
    mov eax, r8d
    dec eax
    imul eax, 90
    add eax, r9d
    cmp byte [rdi + rax], 0
    jne .d_down
    mov byte [rdi + rax], 2
    mov [rsi + rcx*4], eax
    inc ecx
.d_down:
    mov eax, r8d
    inc eax
    cmp eax, r14d
    jge .d_left
    imul eax, 90
    add eax, r9d
    cmp byte [rdi + rax], 0
    jne .d_left
    mov byte [rdi + rax], 2
    mov [rsi + rcx*4], eax
    inc ecx
.d_left:
    test r9d, r9d
    jz .d_right
    mov eax, r8d
    imul eax, 90
    add eax, r9d
    dec eax
    cmp byte [rdi + rax], 0
    jne .d_right
    mov byte [rdi + rax], 2
    mov [rsi + rcx*4], eax
    inc ecx
.d_right:
    mov eax, r9d
    inc eax
    cmp eax, r14d
    jge .dfs
    mov eax, r8d
    imul eax, 90
    add eax, r9d
    inc eax
    cmp byte [rdi + rax], 0
    jne .dfs
    mov byte [rdi + rax], 2
    mov [rsi + rcx*4], eax
    inc ecx
    jmp .dfs
.cell_next:
    inc ebx
    jmp .cell
.done:
    mov eax, r15d
    add rsp, 8
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbp
    pop rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits