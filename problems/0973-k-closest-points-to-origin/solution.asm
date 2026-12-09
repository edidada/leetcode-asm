; LeetCode 973. K Closest Points to Origin
; int **kClosest(int **points, int pointsSize, int *pointsColSize, int k,
;                int *returnSize, int **returnColumnSizes)
; 平方距离排序的 k 次选择：每轮挑出当前最近且未被选中的点。
;
; System V AMD64 ABI:
;   rdi = points, esi = n, rdx = colSize, ecx = k, r8 = returnSize, r9 = returnColumnSizes

default rel

section .bss
align 8
kc_data:    resd 4000
kc_cols:    resd 1000
kc_ptrs:    resq 1000
kc_used:    resb 1000

section .text
global kClosest
kClosest:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15

    mov     r12, rdi                ; points
    mov     r13d, esi               ; n
    mov     r14d, ecx               ; k
    mov     r15, r8                 ; returnSize
    mov     rbx, r9                 ; returnColumnSizes

    lea     rbp, [rel kc_data]
    lea     rdi, [rel kc_ptrs]
    lea     rsi, [rel kc_cols]
    lea     rdx, [rel kc_used]

    xor     ecx, ecx
.clear:
    cmp     ecx, r13d
    jge     .pickinit
    movsxd  rax, ecx
    mov     byte [rdx + rax], 0
    inc     ecx
    jmp     .clear

.pickinit:
    xor     r8d, r8d                ; 已选出个数
.pick:
    cmp     r8d, r14d
    jge     .done
    xor     r9d, r9d                ; 最佳下标
    mov     r10d, 0x7fffffff        ; 最佳距离
    xor     ecx, ecx
.scan:
    cmp     ecx, r13d
    jge     .found
    movsxd  rax, ecx
    cmp     byte [rdx + rax], 0
    jne     .scannext
    mov     r11, [r12 + rax*8]      ; 点坐标
    movsxd  rax, dword [r11]
    imul    rax, rax
    movsxd  r11, dword [r11 + 4]
    imul    r11, r11
    add     rax, r11                ; 平方距离
    cmp     eax, r10d
    jge     .scannext
    mov     r10d, eax
    mov     r9d, ecx
.scannext:
    inc     ecx
    jmp     .scan

.found:
    movsxd  rax, r9d
    mov     byte [rdx + rax], 1
    mov     r11, [r12 + rax*8]      ; 选中的点
    movsxd  rcx, r8d
    lea     r10, [rbp + rcx*8]      ; kc_data 每行两个 int
    mov     eax, [r11]
    mov     [r10], eax
    mov     eax, [r11 + 4]
    mov     [r10 + 4], eax
    mov     [rdi + rcx*8], r10
    mov     dword [rsi + rcx*4], 2
    inc     r8d
    jmp     .pick

.done:
    mov     [r15], r14d
    lea     rax, [rel kc_cols]
    mov     [rbx], rax
    lea     rax, [rel kc_ptrs]
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits