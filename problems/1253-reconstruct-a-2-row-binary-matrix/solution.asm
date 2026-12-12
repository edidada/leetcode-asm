; LeetCode 1253. Reconstruct a 2-Row Binary Matrix
; int** reconstructMatrix(int upper, int lower, int* colsum, int colsumSize,
;                        int* returnSize, int** returnColumnSizes)
;
; 先数 2 的列数 c2 与 1 的列数 c1：
;   必要条件 upper + lower == 2*c2 + c1 且 upper >= c2、lower >= c2。
; 2 的列两行都填 1；1 的列按剩余额度先填上行再填下行。

extern malloc

section .text
global reconstructMatrix
reconstructMatrix:
    push    rbp
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 40

    mov     r12d, edi                 ; upper
    mov     r13d, esi                 ; lower
    mov     r14, rdx                  ; colsum
    mov     r15d, ecx                 ; colsumSize
    mov     rbx, r8                   ; returnSize
    mov     rbp, r9                   ; returnColumnSizes

    xor     r8d, r8d                  ; c2
    xor     r9d, r9d                  ; c1
    xor     ecx, ecx
.cnt:
    cmp     ecx, r15d
    jge     .chk
    mov     eax, [r14 + rcx*4]
    cmp     eax, 2
    jne     .c1
    inc     r8d
    jmp     .cn
.c1:
    cmp     eax, 1
    jne     .cn
    inc     r9d
.cn:
    inc     ecx
    jmp     .cnt

.chk:
    lea     eax, [r12d + r13d]
    mov     edx, r8d
    add     edx, edx
    add     edx, r9d
    cmp     eax, edx
    jne     .fail
    cmp     r12d, r8d
    jl      .fail
    cmp     r13d, r8d
    jl      .fail

    mov     [rsp+24], r8d             ; c2（malloc 会破坏 r8/r9，先存栈）

    mov     edi, 16
    call    malloc wrt ..plt
    mov     [rsp], rax                ; rows
    mov     eax, r15d
    add     eax, eax
    movsxd  rdi, eax
    shl     rdi, 2
    call    malloc wrt ..plt
    mov     [rsp+8], rax              ; 数据块
    mov     edi, 8
    call    malloc wrt ..plt
    mov     [rsp+16], rax             ; rcs

    mov     r10, [rsp]
    mov     r11, [rsp+8]
    mov     [r10], r11
    movsxd  rax, r15d
    lea     rax, [r11 + rax*4]
    mov     [r10+8], rax

    mov     rcx, [rsp+16]
    mov     [rcx], r15d
    mov     [rcx+4], r15d
    mov     [rbp], rcx

    mov     r8d, r12d
    sub     r8d, [rsp+24]             ; 剩余可填上行的 1
    mov     r9d, r13d
    sub     r9d, [rsp+24]             ; 剩余可填下行的 1

    mov     r10, [rsp]
    mov     r11, [r10]                ; row0
    mov     rdx, [r10+8]              ; row1
    xor     ecx, ecx
.fl:
    cmp     ecx, r15d
    jge     .done
    mov     eax, [r14 + rcx*4]
    movsxd  rsi, ecx
    test    eax, eax
    jz      .z
    cmp     eax, 2
    je      .two
    test    r8d, r8d
    jle     .one_low
    mov     dword [r11 + rsi*4], 1
    dec     r8d
    jmp     .fln
.one_low:
    mov     dword [rdx + rsi*4], 1
    dec     r9d
    jmp     .fln
.two:
    dec     r8d
    dec     r9d
    mov     dword [r11 + rsi*4], 1
    mov     dword [rdx + rsi*4], 1
    jmp     .fln
.z:
    mov     dword [r11 + rsi*4], 0
    mov     dword [rdx + rsi*4], 0
.fln:
    inc     ecx
    jmp     .fl

.done:
    mov     dword [rbx], 2
    mov     rax, [rsp]
    add     rsp, 40
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    pop     rbp
    ret

.fail:
    mov     dword [rbx], 0
    xor     eax, eax
    add     rsp, 40
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    pop     rbp
    ret

section .note.GNU-stack noalloc noexec nowrite progbits