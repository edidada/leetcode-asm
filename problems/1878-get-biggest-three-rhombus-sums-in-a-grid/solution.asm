; LeetCode 1878. Get Biggest Three Rhombus Sums in a Grid
; int *getBiggestThree(int **grid, int gridSize, int *gridColSize,
;                     int *returnSize)
; 枚举每个中心与半径，沿四条边累加，再减去被重复计算的四个顶点。
; 所有菱形和都尝试插入大小为 3 的降序去重表，最后返回前三个。
;
; System V AMD64 ABI: rdi = grid, esi = gridSize, rdx = gridColSize,
;                     rcx = returnSize, 返回值 rax

default rel

section .bss
align 4
rb_top:
    resd 3
rb_result:
    resd 3

section .text
global getBiggestThree
getBiggestThree:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15

    mov     r12, rdi                ; grid
    mov     r13d, esi               ; 行数
    mov     rbp, rcx                ; returnSize
    mov     r14d, dword [rdx]       ; 列数

    mov     dword [rel rb_top], -1
    mov     dword [rel rb_top + 4], -1
    mov     dword [rel rb_top + 8], -1

    xor     r15d, r15d              ; r
.row:
    cmp     r15d, r13d
    jge     .done
    xor     ebx, ebx                ; c
.col:
    cmp     ebx, r14d
    jge     .next_row

    mov     rax, qword [r12 + r15*8]
    mov     eax, dword [rax + rbx*4]
    call    .add

    ; maxk = min(r, m-1-r, c, n-1-c)
    mov     r8d, r15d
    mov     eax, r13d
    dec     eax
    sub     eax, r15d
    cmp     eax, r8d
    cmovl   r8d, eax
    mov     eax, ebx
    cmp     eax, r8d
    cmovl   r8d, eax
    mov     eax, r14d
    dec     eax
    sub     eax, ebx
    cmp     eax, r8d
    cmovl   r8d, eax

    mov     r9d, 1                  ; 半径 k
.kloop:
    cmp     r9d, r8d
    jg      .next_col

    xor     r10d, r10d              ; 菱形和
    ; 上 -> 右
    xor     ecx, ecx
.e1:
    cmp     ecx, r9d
    jg      .e1_done
    mov     eax, r15d
    sub     eax, r9d
    add     eax, ecx
    mov     r11d, ebx
    add     r11d, ecx
    mov     rdx, qword [r12 + rax*8]
    add     r10d, dword [rdx + r11*4]
    inc     ecx
    jmp     .e1
.e1_done:
    ; 右 -> 下
    xor     ecx, ecx
.e2:
    cmp     ecx, r9d
    jg      .e2_done
    mov     eax, r15d
    add     eax, ecx
    mov     r11d, ebx
    add     r11d, r9d
    sub     r11d, ecx
    mov     rdx, qword [r12 + rax*8]
    add     r10d, dword [rdx + r11*4]
    inc     ecx
    jmp     .e2
.e2_done:
    ; 下 -> 左
    xor     ecx, ecx
.e3:
    cmp     ecx, r9d
    jg      .e3_done
    mov     eax, r15d
    add     eax, r9d
    sub     eax, ecx
    mov     r11d, ebx
    sub     r11d, ecx
    mov     rdx, qword [r12 + rax*8]
    add     r10d, dword [rdx + r11*4]
    inc     ecx
    jmp     .e3
.e3_done:
    ; 左 -> 上
    xor     ecx, ecx
.e4:
    cmp     ecx, r9d
    jg      .e4_done
    mov     eax, r15d
    sub     eax, ecx
    mov     r11d, ebx
    sub     r11d, r9d
    add     r11d, ecx
    mov     rdx, qword [r12 + rax*8]
    add     r10d, dword [rdx + r11*4]
    inc     ecx
    jmp     .e4
.e4_done:
    ; 每个顶点在两条边上各算了一次，各减去一次
    mov     eax, r15d
    sub     eax, r9d
    mov     rdx, qword [r12 + rax*8]
    mov     r11d, ebx
    sub     r10d, dword [rdx + r11*4]

    mov     eax, r15d
    mov     rdx, qword [r12 + rax*8]
    mov     r11d, ebx
    add     r11d, r9d
    sub     r10d, dword [rdx + r11*4]

    mov     eax, r15d
    add     eax, r9d
    mov     rdx, qword [r12 + rax*8]
    mov     r11d, ebx
    sub     r10d, dword [rdx + r11*4]

    mov     eax, r15d
    mov     rdx, qword [r12 + rax*8]
    mov     r11d, ebx
    sub     r11d, r9d
    sub     r10d, dword [rdx + r11*4]

    mov     eax, r10d
    call    .add

    inc     r9d
    jmp     .kloop

.next_col:
    inc     ebx
    jmp     .col
.next_row:
    inc     r15d
    jmp     .row

.done:
    lea     rdi, [rel rb_result]
    lea     rsi, [rel rb_top]
    xor     ecx, ecx
.copy:
    cmp     ecx, 3
    jge     .ret
    mov     eax, dword [rsi + rcx*4]
    test    eax, eax
    js      .ret
    mov     dword [rdi + rcx*4], eax
    inc     ecx
    jmp     .copy
.ret:
    mov     dword [rbp], ecx
    mov     rax, rdi

    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

; 把 eax 插入降序去重的前三表
.add:
    lea     rdi, [rel rb_top]
    cmp     eax, dword [rdi]
    je      .add_ret
    cmp     eax, dword [rdi + 4]
    je      .add_ret
    cmp     eax, dword [rdi + 8]
    je      .add_ret

    cmp     eax, dword [rdi]
    jle     .try1
    mov     edx, dword [rdi + 4]
    mov     dword [rdi + 8], edx
    mov     edx, dword [rdi]
    mov     dword [rdi + 4], edx
    mov     dword [rdi], eax
    ret
.try1:
    cmp     eax, dword [rdi + 4]
    jle     .try2
    mov     edx, dword [rdi + 4]
    mov     dword [rdi + 8], edx
    mov     dword [rdi + 4], eax
    ret
.try2:
    cmp     eax, dword [rdi + 8]
    jle     .add_ret
    mov     dword [rdi + 8], eax
.add_ret:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
