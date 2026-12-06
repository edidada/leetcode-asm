; LeetCode 1901. Find a Peak Element II
; int *findPeakGrid(int **mat, int matSize, int *matColSize, int *returnSize)
; 对列二分：取中间列的最大值所在行，比较它左右相邻元素。
; 若左右都不更大则为峰值；若左侧更大则峰值在左半部分，否则在右半部分。
;
; System V AMD64 ABI: rdi = mat, esi = matSize, rdx = matColSize,
;                     rcx = returnSize, 返回值 rax

default rel

section .bss
align 4
fp_result:
    resd 2

section .text
global findPeakGrid
findPeakGrid:
    push    rbx
    push    r12
    push    r13
    push    r14

    mov     r12, rcx                ; returnSize
    mov     r8d, dword [rdx]        ; 列数
    mov     r14d, r8d
    dec     r14d                    ; 列数 - 1

    xor     r9d, r9d                ; lo
    mov     r10d, r14d              ; hi
.loop:
    cmp     r9d, r10d
    jg      .fallback

    lea     r11d, [r9 + r10]
    shr     r11d, 1                 ; mid

    ; 找中间列的最大值所在行
    xor     ebx, ebx
    mov     rax, qword [rdi]
    mov     eax, dword [rax + r11*4]
    mov     edx, 1
.row_loop:
    cmp     edx, esi
    jge     .row_done
    mov     rcx, qword [rdi + rdx*8]
    cmp     dword [rcx + r11*4], eax
    jle     .row_next
    mov     eax, dword [rcx + r11*4]
    mov     ebx, edx
.row_next:
    inc     edx
    jmp     .row_loop
.row_done:
    mov     rcx, qword [rdi + rbx*8]
    mov     eax, dword [rcx + r11*4] ; 中心值

    mov     edx, -1                  ; 左邻居
    test    r11d, r11d
    jz      .no_left
    mov     edx, dword [rcx + r11*4 - 4]
.no_left:
    mov     r13d, -1                 ; 右邻居
    cmp     r11d, r14d
    jge     .no_right
    mov     r13d, dword [rcx + r11*4 + 4]
.no_right:
    cmp     eax, edx
    jl      .go_left
    cmp     eax, r13d
    jl      .go_right

    lea     rdx, [rel fp_result]
    mov     dword [rdx], ebx
    mov     dword [rdx + 4], r11d
    mov     rax, rdx
    mov     dword [r12], 2
    jmp     .ret

.go_left:
    lea     r10d, [r11 - 1]
    jmp     .loop
.go_right:
    lea     r9d, [r11 + 1]
    jmp     .loop

.fallback:
    lea     rdx, [rel fp_result]
    mov     dword [rdx], 0
    mov     dword [rdx + 4], 0
    mov     rax, rdx
    mov     dword [r12], 2

.ret:
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
