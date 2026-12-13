; 378. Kth Smallest Element in a Sorted Matrix -- 值域二分 + 每行二分计数
default rel
section .text
global kthSmallest
kthSmallest:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15

    mov     r12, rdi                ; matrix
    mov     r13d, esi               ; n
    mov     r14d, ecx               ; k
    mov     r15, rdx                ; colSize

    mov     rax, [r12]
    mov     ebx, [rax]                ; lo = matrix[0][0]
    mov     eax, r13d
    dec     eax
    cdqe
    mov     rax, [r12 + rax*8]      ; 最后一行
    mov     ecx, r13d
    dec     ecx
    movsxd  rcx, ecx
    mov     edx, [rax + rcx*4]      ; hi = matrix[n-1][n-1]
    mov     r11d, edx

.loop:
    cmp     ebx, r11d
    jge     .done
    mov     eax, ebx
    mov     edx, r11d
    sub     edx, eax
    sar     edx, 1
    add     eax, edx                ; mid
    mov     r8d, eax                ; mid

    xor     r9d, r9d                ; count
    xor     r10d, r10d              ; row
.row:
    cmp     r10d, r13d
    jge     .rowdone
    movsxd  rax, r10d
    mov     rsi, [r12 + rax*8]      ; row ptr
    movsxd  rdx, r13d
    mov     ecx, 0                  ; 二分：<= mid 的个数
    mov     rdi, rdx
.bin:
    cmp     rcx, rdi
    jge     .binend
    lea     rax, [rcx + rdi]
    shr     rax, 1
    mov     edx, [rsi + rax*4]
    cmp     edx, r8d
    jg      .hi
    lea     rcx, [rax + 1]
    jmp     .bin
.hi:
    mov     rdi, rax
    jmp     .bin
.binend:
    add     r9d, ecx
    inc     r10d
    jmp     .row
.rowdone:
    cmp     r9d, r14d
    jl      .low
    mov     r11d, r8d
    jmp     .loop
.low:
    lea     ebx, [r8 + 1]
    jmp     .loop
.done:
    mov     eax, ebx
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret