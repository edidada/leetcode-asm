; LeetCode 733. Flood Fill
; int **floodFill(int **image, int imageSize, int *imageColSize, int sr, int sc,
;                 int color, int *returnSize, int **returnColumnSizes)
;
; 以原色为标记做 BFS 四邻域染色，原地修改后原样返回 image。

default rel

section .bss
q733: resd 2*3000

section .text

global floodFill
floodFill:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    mov     r12, rdi
    mov     r13d, esi
    mov     r14, rdx
    mov     ebx, ecx
    mov     ebp, r8d
    mov     r15d, r9d
    mov     rax, [r12 + rbx*8]
    mov     r10d, [rax + rbp*4]
    cmp     r10d, r15d
    je      .ret
    lea     r8, [q733]
    xor     r9d, r9d
    mov     [r8], ebx
    mov     [r8 + 4], ebp
    mov     r11d, 1
    mov     rax, [r12 + rbx*8]
    mov     [rax + rbp*4], r15d
.bfs:
    cmp     r9d, r11d
    jge     .ret
    mov     ebx, [r8 + r9*8]
    mov     ebp, [r8 + r9*8 + 4]
    inc     r9d
    lea     edi, [rbx - 1]
    mov     esi, ebp
    call    .try
    lea     edi, [rbx + 1]
    mov     esi, ebp
    call    .try
    mov     edi, ebx
    lea     esi, [rbp - 1]
    call    .try
    mov     edi, ebx
    lea     esi, [rbp + 1]
    call    .try
    jmp     .bfs
.try:
    test    edi, edi
    js      .no
    cmp     edi, r13d
    jge     .no
    test    esi, esi
    js      .no
    mov     ecx, [r14 + rdi*4]
    cmp     esi, ecx
    jge     .no
    mov     rax, [r12 + rdi*8]
    cmp     [rax + rsi*4], r10d
    jne     .no
    mov     [rax + rsi*4], r15d
    mov     [r8 + r11*8], edi
    mov     [r8 + r11*8 + 4], esi
    inc     r11d
.no:
    ret
.ret:
    mov     rcx, [rsp + 56]
    mov     [rcx], r13d
    mov     rcx, [rsp + 64]
    mov     [rcx], r14
    mov     rax, r12
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret
