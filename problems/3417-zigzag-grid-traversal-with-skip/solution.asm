; LeetCode 3417. Zigzag Grid Traversal With Skip
; int *zigzagTraversal(int **grid, int gridSize, int *gridColSize, int *returnSize)
; 按之字形顺序遍历（偶数行从左到右，奇数行从右到左），
; 只收集遍历序号为偶数的格子，结果写入静态缓冲区。
;
; System V AMD64 ABI: rdi = grid, esi = gridSize, rdx = gridColSize,
;                     rcx = returnSize

default rel

section .bss
align 4
zigzag_buffer:
    resd 10000

section .text
global zigzagTraversal
zigzagTraversal:
    push    rbx
    push    r12
    push    rcx                     ; 保存 returnSize 指针
    lea     r12, [rel zigzag_buffer]
    xor     r8d, r8d                ; 行号
    xor     r9d, r9d                ; 遍历序号，决定是否收集
    xor     r10d, r10d              ; 输出个数

.row:
    cmp     r8d, esi
    jge     .done
    mov     rax, qword [rdi + r8*8] ; 当前行指针
    mov     r11d, dword [rdx + r8*4]; 当前行列数
    test    r8d, 1
    jnz     .reverse
    xor     ecx, ecx                ; 从左到右

.forward:
    cmp     ecx, r11d
    jge     .next_row
    test    r9d, 1
    jnz     .forward_skip
    mov     ebx, dword [rax + rcx*4]
    mov     dword [r12 + r10*4], ebx
    inc     r10d
.forward_skip:
    inc     r9d
    inc     ecx
    jmp     .forward

.reverse:
    lea     ecx, [r11 - 1]          ; 从右到左
.reverse_loop:
    cmp     ecx, 0
    jl      .next_row
    test    r9d, 1
    jnz     .reverse_skip
    mov     ebx, dword [rax + rcx*4]
    mov     dword [r12 + r10*4], ebx
    inc     r10d
.reverse_skip:
    inc     r9d
    dec     ecx
    jmp     .reverse_loop

.next_row:
    inc     r8d
    jmp     .row

.done:
    mov     rax, qword [rsp]        ; returnSize 指针
    mov     dword [rax], r10d
    lea     rax, [rel zigzag_buffer]
    pop     rcx
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
