; LeetCode 1291. Sequential Digits
; int* sequentialDigits(int low, int high, int* returnSize)
;
; 按位数枚举：长度 L 的数由起始数字 d 唯一确定（数字为 d, d+1, ..., d+L-1），
; d 的取值范围是 1 .. 10-L。

extern malloc

section .text
global sequentialDigits
sequentialDigits:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 16

    mov     r12d, edi                 ; low
    mov     r13d, esi                 ; high
    mov     r14, rdx                  ; returnSize

    mov     edi, 256
    call    malloc wrt ..plt
    mov     r15, rax                  ; 结果数组（最多 36 个）
    xor     ebx, ebx                  ; 计数

    mov     r8d, 2                    ; 长度
.len:
    cmp     r8d, 10
    jge     .done
    mov     r9d, 1                    ; 起始数字
.st:
    mov     eax, 10
    sub     eax, r8d                  ; 最大起始数字
    cmp     r9d, eax
    jg      .lenx
    ; 构造数字
    xor     r10d, r10d
    xor     ecx, ecx
.bd:
    cmp     ecx, r8d
    jge     .chk
    mov     eax, r9d
    add     eax, ecx
    imul    r10d, r10d, 10
    add     r10d, eax
    inc     ecx
    jmp     .bd
.chk:
    cmp     r10d, r12d
    jl      .nx
    cmp     r10d, r13d
    jg      .nx
    mov     [r15 + rbx*4], r10d
    inc     ebx
.nx:
    inc     r9d
    jmp     .st
.lenx:
    inc     r8d
    jmp     .len
.done:
    mov     [r14], ebx
    mov     rax, r15
    add     rsp, 16
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits