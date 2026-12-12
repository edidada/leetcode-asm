; LeetCode 1054. Distant Barcodes
; int* rearrangeBarcodes(int* barcodes, int barcodesSize, int* returnSize)
;
; 统计出现次数后按次数降序排开，然后先填偶数位、再填奇数位。
; 最多次数的元素被均匀摊在两个位置间隔上，因此不会相邻重复。

extern malloc

section .bss
align 4
db_cnt: resd 10002
db_val: resd 10002
db_num: resd 10002

section .text
global rearrangeBarcodes
rearrangeBarcodes:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 40

    mov     rbx, rdi
    mov     r12d, esi
    mov     [rsp + 0], rdx
    lea     rdi, [rel db_cnt]
    xor     eax, eax
    mov     ecx, 10001
    rep stosd

    lea     r10, [rel db_cnt]
    xor     ecx, ecx
.cn:
    cmp     ecx, r12d
    jge     .cnd
    movsxd  rax, ecx
    mov     edx, [rbx + rax*4]
    movsxd  rdx, edx
    inc     dword [r10 + rdx*4]
    inc     ecx
    jmp     .cn
.cnd:
    lea     r13, [rel db_val]
    lea     r14, [rel db_num]
    xor     r15d, r15d
    xor     ecx, ecx
.dist:
    cmp     ecx, 10001
    jge     .distd
    movsxd  rax, ecx
    mov     edx, [r10 + rax*4]
    test    edx, edx
    jz      .dn
    movsxd  rax, r15d
    mov     [r13 + rax*4], ecx
    mov     [r14 + rax*4], edx
    inc     r15d
.dn:
    inc     ecx
    jmp     .dist
.distd:
    mov     r8d, 1
.s:
    cmp     r8d, r15d
    jge     .sd
    movsxd  rax, r8d
    mov     r9d, [r13 + rax*4]
    mov     r10d, [r14 + rax*4]
    mov     ecx, r8d
    dec     ecx
.si:
    test    ecx, ecx
    js      .sip
    movsxd  rax, ecx
    mov     edx, [r14 + rax*4]
    cmp     edx, r10d
    jle     .sip
    mov     [r14 + rax*4 + 4], edx
    mov     edx, [r13 + rax*4]
    mov     [r13 + rax*4 + 4], edx
    dec     ecx
    jmp     .si
.sip:
    inc     ecx
    movsxd  rcx, ecx
    mov     [r14 + rcx*4], r10d
    mov     [r13 + rcx*4], r9d
    inc     r8d
    jmp     .s
.sd:
    movsxd  rdi, r12d
    shl     rdi, 2
    call    malloc wrt ..plt
    mov     rbx, rax
    xor     ebp, ebp
    xor     r8d, r8d
.g:
    cmp     r8d, r15d
    jge     .gd
    movsxd  rax, r8d
    mov     r9d, [r13 + rax*4]
    mov     r10d, [r14 + rax*4]
.t:
    test    r10d, r10d
    jle     .tn
    movsxd  rax, ebp
    mov     [rbx + rax*4], r9d
    add     ebp, 2
    cmp     ebp, r12d
    jl      .tk
    mov     ebp, 1
.tk:
    dec     r10d
    jmp     .t
.tn:
    inc     r8d
    jmp     .g
.gd:
    mov     rcx, [rsp + 0]
    mov     [rcx], r12d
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