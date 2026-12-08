; LeetCode 3363. Find the Maximum Number of Fruits Collected
; int maxCollectedFruits(int **fruits, int fruitsSize, int *fruitsColSize)
; 第一个孩子被迫走主对角线。第二个孩子从右上角出发，只会在主对角线上方；
; 第三个孩子从左下角出发，只会在主对角线下方。三者除终点外不重叠。
; 分别对两个三角形做 DP，答案为对角线元素和 + dp[n-2][n-1] + dp[n-1][n-2]。
;
; System V AMD64 ABI: rdi = fruits, esi = n, rdx = fruitsColSize

default rel

section .bss
align 4
fp_dp:
    resd 1000000

section .text
global maxCollectedFruits
maxCollectedFruits:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15

    mov     r12, rdi                ; fruits
    mov     r13d, esi               ; n
    cmp     r13d, 1
    jg      .normal
    je      .one
    xor     eax, eax
    jmp     .epilogue

.one:
    mov     rax, qword [r12]
    mov     eax, dword [rax]
    jmp     .epilogue

.normal:
    lea     rbx, [rel fp_dp]

    ; 清空 n*n 的 DP 表，初始化为一个足够小的负数
    mov     rdi, rbx
    mov     eax, -1000000000
    mov     ecx, r13d
    imul    ecx, r13d
    rep stosd

    ; dp[0][n-1] = fruits[0][n-1]
    mov     eax, r13d
    dec     eax
    mov     rcx, qword [r12]
    mov     edx, dword [rcx + rax*4]
    mov     dword [rbx + rax*4], edx

    ; 第二个孩子：从右上到右下，遍历主对角线以上的格子
    mov     r8d, 1                  ; row
.row1:
    cmp     r8d, r13d
    jge     .phase2
    mov     r9d, r8d
    inc     r9d                     ; col = row + 1
.col1:
    cmp     r9d, r13d
    jge     .row1_next

    mov     eax, r8d
    imul    eax, r13d
    add     eax, r9d                ; cur
    mov     edx, eax
    sub     edx, r13d               ; cur - n

    mov     r10d, dword [rbx + rdx*4] ; 正上方
    mov     ecx, edx
    dec     ecx
    mov     r11d, dword [rbx + rcx*4] ; 左上方
    cmp     r11d, r10d
    cmovg   r10d, r11d

    mov     ecx, r9d
    inc     ecx
    cmp     ecx, r13d
    jge     .no_right_up
    mov     ecx, edx
    inc     ecx
    mov     r11d, dword [rbx + rcx*4] ; 右上方
    cmp     r11d, r10d
    cmovg   r10d, r11d
.no_right_up:

    mov     rax, qword [r12 + r8*8]
    mov     ecx, dword [rax + r9*4]
    add     r10d, ecx

    mov     eax, r8d
    imul    eax, r13d
    add     eax, r9d
    mov     dword [rbx + rax*4], r10d
    inc     r9d
    jmp     .col1
.row1_next:
    inc     r8d
    jmp     .row1

.phase2:
    ; dp[n-1][0] = fruits[n-1][0]
    mov     eax, r13d
    dec     eax                     ; n - 1
    mov     rcx, qword [r12 + rax*8]
    mov     edx, dword [rcx]
    imul    eax, r13d               ; (n - 1) * n
    mov     dword [rbx + rax*4], edx

    ; 第三个孩子：从左下到右下，遍历主对角线以下的格子
    mov     r9d, 1                  ; col
.col2:
    cmp     r9d, r13d
    jge     .answer
    mov     r8d, r9d
    inc     r8d                     ; row = col + 1
.row2:
    cmp     r8d, r13d
    jge     .col2_next

    mov     eax, r8d
    imul    eax, r13d
    add     eax, r9d                ; cur
    mov     edx, eax
    dec     edx                     ; cur - 1

    mov     r10d, dword [rbx + rdx*4] ; 正左方
    mov     ecx, edx
    sub     ecx, r13d
    mov     r11d, dword [rbx + rcx*4] ; 左上方
    cmp     r11d, r10d
    cmovg   r10d, r11d

    mov     ecx, r8d
    inc     ecx
    cmp     ecx, r13d
    jge     .no_left_down
    mov     ecx, eax
    add     ecx, r13d
    dec     ecx                     ; (row+1)*n + (col-1)
    mov     r11d, dword [rbx + rcx*4] ; 左下方
    cmp     r11d, r10d
    cmovg   r10d, r11d
.no_left_down:

    mov     rax, qword [r12 + r8*8]
    mov     ecx, dword [rax + r9*4]
    add     r10d, ecx

    mov     eax, r8d
    imul    eax, r13d
    add     eax, r9d
    mov     dword [rbx + rax*4], r10d
    inc     r8d
    jmp     .row2
.col2_next:
    inc     r9d
    jmp     .col2

.answer:
    ; dp[n-2][n-1]
    mov     ecx, r13d
    dec     ecx                     ; n - 1
    mov     eax, r13d
    sub     eax, 2
    imul    eax, r13d
    add     eax, ecx
    mov     edx, dword [rbx + rax*4]

    ; dp[n-1][n-2]
    mov     eax, r13d
    dec     eax
    imul    eax, r13d
    add     eax, r13d
    sub     eax, 2
    add     edx, dword [rbx + rax*4]

    ; 主对角线水果和
    xor     esi, esi
    xor     ecx, ecx
.diag:
    cmp     ecx, r13d
    jge     .diag_done
    mov     rax, qword [r12 + rcx*8]
    mov     eax, dword [rax + rcx*4]
    add     esi, eax
    inc     ecx
    jmp     .diag
.diag_done:
    add     esi, edx
    mov     eax, esi

.epilogue:
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
