; LeetCode 1765. Map of Highest Peak
; int** highestPeak(int** isWater, int isWaterSize, int* isWaterColSize,
;                   int* returnSize, int** returnColumnSizes)
;
; 多源 BFS：水域高度为 0，其余逐层 +1。

section .bss
dst65:  resd 1000000
que65:  resd 1000000
buf65:  resd 1000000
ptr65:  resq 1000
siz65:  resd 1000
hd65:   resd 1
tl65:   resd 1
nrow65: resd 1
ncol65: resd 1

section .text
global highestPeak
highestPeak:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15
    push    rbp
    sub     rsp, 32

    mov     rbx, rdi                 ; isWater
    mov     r12d, esi                ; rows
    mov     eax, [rdx]               ; cols
    mov     r13d, eax
    mov     [rel nrow65], r12d
    mov     [rel ncol65], r13d
    mov     r14, rcx                 ; returnSize
    mov     r15, r8                  ; returnColumnSizes

    mov     [r14], r12d
    lea     rax, [rel siz65]
    mov     [r15], rax
    xor     ecx, ecx
.sz:
    cmp     ecx, r12d
    jge     .szd
    movsxd  rdx, ecx
    mov     [rax + rdx*4], r13d
    inc     ecx
    jmp     .sz
.szd:
    mov     eax, r12d
    imul    eax, r13d
    mov     ebp, eax                 ; 总数
    lea     r8, [rel dst65]
    xor     ecx, ecx
.ini:
    cmp     ecx, ebp
    jge     .inid
    movsxd  rdx, ecx
    mov     dword [r8 + rdx*4], -1
    inc     ecx
    jmp     .ini
.inid:
    lea     r9, [rel que65]
    mov     dword [rel hd65], 0
    mov     dword [rel tl65], 0
    xor     ecx, ecx
.i:
    cmp     ecx, r12d
    jge     .id
    movsxd  rax, ecx
    mov     rdx, [rbx + rax*8]
    xor     r11d, r11d
.j:
    cmp     r11d, r13d
    jge     .jd
    movsxd  rax, r11d
    mov     eax, [rdx + rax*4]
    test    eax, eax
    jz      .jn
    mov     eax, ecx
    imul    eax, r13d
    add     eax, r11d
    cdqe
    mov     dword [r8 + rax*4], 0
    mov     edx, [rel tl65]
    movsxd  rdx, edx
    mov     [r9 + rdx*4], eax
    inc     dword [rel tl65]
    movsxd  rax, ecx
    mov     rdx, [rbx + rax*8]
.jn:
    inc     r11d
    jmp     .j
.jd:
    inc     ecx
    jmp     .i
.id:
.bfs:
    mov     eax, [rel hd65]
    cmp     eax, [rel tl65]
    jge     .bfsd
    cdqe
    lea     r9, [rel que65]
    mov     eax, [r9 + rax*4]
    inc     dword [rel hd65]
    xor     edx, edx
    div     r13d                     ; eax = r, edx = c
    mov     [rsp], eax               ; r
    mov     [rsp+8], edx             ; c
    imul    eax, r13d
    add     eax, edx
    cdqe
    lea     r8, [rel dst65]
    mov     ecx, [r8 + rax*4]
    inc     ecx
    mov     [rsp+16], ecx            ; nd

    mov     edi, [rsp]
    dec     edi
    mov     esi, [rsp+8]
    mov     edx, [rsp+16]
    call    try65
    mov     edi, [rsp]
    inc     edi
    mov     esi, [rsp+8]
    mov     edx, [rsp+16]
    call    try65
    mov     edi, [rsp]
    mov     esi, [rsp+8]
    dec     esi
    mov     edx, [rsp+16]
    call    try65
    mov     edi, [rsp]
    mov     esi, [rsp+8]
    inc     esi
    mov     edx, [rsp+16]
    call    try65
    jmp     .bfs
.bfsd:
    ; 输出
    lea     r8, [rel buf65]
    lea     r9, [rel dst65]
    xor     ecx, ecx
.cp:
    cmp     ecx, ebp
    jge     .cpd
    movsxd  rax, ecx
    mov     edx, [r9 + rax*4]
    mov     [r8 + rax*4], edx
    inc     ecx
    jmp     .cp
.cpd:
    lea     r9, [rel ptr65]
    xor     ecx, ecx
.ptr:
    cmp     ecx, r12d
    jge     .ptrd
    mov     eax, ecx
    imul    eax, r13d
    cdqe
    lea     rdx, [r8 + rax*4]
    movsxd  rax, ecx
    mov     [r9 + rax*8], rdx
    inc     ecx
    jmp     .ptr
.ptrd:
    lea     rax, [rel ptr65]
    add     rsp, 32
    pop     rbp
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

; edi = 行，esi = 列，edx = 新高度
try65:
    cmp     edi, 0
    jl      .out
    cmp     edi, [rel nrow65]
    jge     .out
    cmp     esi, 0
    jl      .out
    cmp     esi, [rel ncol65]
    jge     .out
    mov     eax, edi
    imul    eax, [rel ncol65]
    add     eax, esi
    cdqe
    lea     r8, [rel dst65]
    cmp     dword [r8 + rax*4], -1
    jne     .out
    mov     [r8 + rax*4], edx
    mov     ecx, [rel tl65]
    movsxd  rcx, ecx
    lea     r9, [rel que65]
    mov     [r9 + rcx*4], eax
    inc     dword [rel tl65]
.out:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
