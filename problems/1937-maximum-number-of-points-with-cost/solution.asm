; LeetCode 1937. Maximum Number of Points with Cost
; long long maxPoints(int **points, int pointsSize, int *pointsColSize)
; 逐行 DP。对上一行的 dp 值，从左到右和从右到左分别维护
; best = max(best - 1, dp[j])，得到移动到当前列的最大收益（减去列距离），
; 再与本行分数相加。答案为最后一行的最大值。
;
; System V AMD64 ABI: rdi = points, esi = pointsSize, rdx = pointsColSize

default rel

section .bss
prev_row: resq 100000
cur_row:  resq 100000

section .text
global maxPoints
maxPoints:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15

    mov     rbx, rdi                ; points
    mov     r12d, esi               ; rows
    mov     r13d, dword [rdx]       ; cols

    lea     r14, [prev_row]
    lea     r15, [cur_row]

    ; prev = 第一行
    mov     rdi, qword [rbx]
    xor     ecx, ecx
.init:
    cmp     ecx, r13d
    jge     .rows
    movsxd  rax, dword [rdi + rcx*4]
    mov     qword [r14 + rcx*8], rax
    inc     ecx
    jmp     .init

.rows:
    mov     ebp, 1
.row_loop:
    cmp     ebp, r12d
    jge     .answer
    mov     rdi, qword [rbx + rbp*8]

    ; 左 -> 右
    mov     r8, -1000000000000000000
    xor     ecx, ecx
.left:
    cmp     ecx, r13d
    jge     .right_init
    mov     r9, qword [r14 + rcx*8]
    cmp     r8, r9
    jge     .left_take
    mov     r8, r9
.left_take:
    mov     qword [r15 + rcx*8], r8
    dec     r8
    inc     ecx
    jmp     .left

.right_init:
    mov     r8, -1000000000000000000
    lea     ecx, [r13 - 1]
.right:
    test    ecx, ecx
    js      .swap
    mov     r9, qword [r14 + rcx*8]
    cmp     r8, r9
    jge     .right_take
    mov     r8, r9
.right_take:
    mov     r10, qword [r15 + rcx*8] ; 左侧结果
    mov     r11, r10
    cmp     r11, r8
    jge     .have_best
    mov     r11, r8
.have_best:
    movsxd  rax, dword [rdi + rcx*4]
    add     r11, rax
    mov     qword [r15 + rcx*8], r11
    dec     r8
    dec     ecx
    jmp     .right

.swap:
    xchg    r14, r15
    inc     ebp
    jmp     .row_loop

.answer:
    mov     rax, -1000000000000000000
    xor     ecx, ecx
.max_loop:
    cmp     ecx, r13d
    jge     .done
    mov     r9, qword [r14 + rcx*8]
    cmp     rax, r9
    jge     .max_next
    mov     rax, r9
.max_next:
    inc     ecx
    jmp     .max_loop

.done:
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
