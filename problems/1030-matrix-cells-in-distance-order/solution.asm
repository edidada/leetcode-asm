; LeetCode 1030. Matrix Cells in Distance Order
; int** allCellsDistOrder(int rows, int cols, int rCenter, int cCenter,
;                         int* returnSize, int** returnColumnSizes)
;
; 按曼哈顿距离从 0 开始逐层收集：对每个距离值扫描全网格，命中就追加。
; 这样天然按距离升序，且同距离保持行优先顺序。

extern malloc

section .text
global allCellsDistOrder
allCellsDistOrder:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 40

    mov     r14d, edi
    mov     r15d, esi
    mov     [rsp + 0], edx
    mov     [rsp + 4], ecx
    mov     [rsp + 8], r8
    mov     [rsp + 16], r9

    mov     eax, r14d
    imul    eax, r15d
    mov     r13d, eax

    movsxd  rdi, r13d
    shl     rdi, 3
    call    malloc wrt ..plt
    mov     r12, rax

    movsxd  rdi, r13d
    shl     rdi, 3
    call    malloc wrt ..plt
    mov     rbx, rax

    movsxd  rdi, r13d
    shl     rdi, 2
    call    malloc wrt ..plt
    mov     rbp, rax

    mov     dword [rsp + 24], 0
    mov     dword [rsp + 28], 0
.od:
    mov     eax, r14d
    add     eax, r15d
    sub     eax, 2
    mov     ecx, [rsp + 28]
    cmp     ecx, eax
    jg      .odd
    xor     r8d, r8d
.rd:
    cmp     r8d, r14d
    jge     .rdd
    xor     r9d, r9d
.cd:
    cmp     r9d, r15d
    jge     .cdd
    mov     eax, r8d
    sub     eax, [rsp + 0]
    mov     edx, eax
    sar     edx, 31
    xor     eax, edx
    sub     eax, edx
    mov     ecx, r9d
    sub     ecx, [rsp + 4]
    mov     edx, ecx
    sar     edx, 31
    xor     ecx, edx
    sub     ecx, edx
    add     eax, ecx
    cmp     eax, [rsp + 28]
    jne     .cn
    mov     ecx, [rsp + 24]
    movsxd  rdx, ecx
    mov     [r12 + rdx*8], r8d
    mov     [r12 + rdx*8 + 4], r9d
    mov     dword [rbp + rdx*4], 2
    lea     rax, [r12 + rdx*8]
    mov     [rbx + rdx*8], rax
    inc     ecx
    mov     [rsp + 24], ecx
.cn:
    inc     r9d
    jmp     .cd
.cdd:
    inc     r8d
    jmp     .rd
.rdd:
    inc     dword [rsp + 28]
    jmp     .od
.odd:
    mov     eax, [rsp + 24]
    mov     rcx, [rsp + 8]
    mov     [rcx], eax
    mov     rcx, [rsp + 16]
    mov     [rcx], rbp
    mov     rax, rbx
    add     rsp, 40
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits