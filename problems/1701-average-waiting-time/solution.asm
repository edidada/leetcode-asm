; LeetCode 1701. Average Waiting Time
; double averageWaitingTime(int** customers, int customersSize, int* customersColSize)
;
; 顺序模拟，维护厨师空闲时刻。

section .text
global averageWaitingTime
averageWaitingTime:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15

    mov     rbx, rdi
    mov     r12d, esi
    xor     r13, r13                 ; 当前空闲时刻
    xor     r14, r14                 ; 等待总时长
    xor     ecx, ecx
.l:
    cmp     ecx, r12d
    jge     .ld
    movsxd  rax, ecx
    mov     rdx, [rbx + rax*8]       ; 行指针
    movsxd  r8, dword [rdx]          ; 到达
    movsxd  r9, dword [rdx + 4]      ; 时长
    mov     r10, r13
    cmp     r10, r8
    jge     .st
    mov     r10, r8
.st:
    lea     r11, [r10 + r9]          ; 结束时刻
    mov     r13, r11
    sub     r11, r8
    add     r14, r11
    inc     ecx
    jmp     .l
.ld:
    cvtsi2sd xmm0, r14
    cvtsi2sd xmm1, r12d
    divsd   xmm0, xmm1
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
