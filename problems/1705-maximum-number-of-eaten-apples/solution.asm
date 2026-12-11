; LeetCode 1705. Maximum Number of Eaten Apples
; int eatenApples(int* apples, int* days, int n)
;
; 按天模拟，pending[过期日] 记录当天仍可吃的苹果数；指针 cur 只向前推进。

section .bss
pend05: resd 40005
maxex05: resd 1

section .text
global eatenApples
eatenApples:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15
    push    rbp

    mov     rbx, rdi                 ; apples
    mov     r12, rsi                 ; days
    mov     r13d, edx                ; n
    lea     r14, [rel pend05]
    mov     dword [rel maxex05], 0
    xor     ecx, ecx
.z:
    cmp     ecx, 40005
    jge     .zd
    movsxd  rax, ecx
    mov     dword [r14 + rax*4], 0
    inc     ecx
    jmp     .z
.zd:
    mov     ebp, 1                   ; 天数
    mov     r15d, 1                  ; 最早可吃的过期日指针
    xor     r8d, r8d                 ; 吃掉的个数
    ; 天数上界：n + 最大 days
    mov     eax, r13d
    add     eax, 20000
    add     eax, 2
    mov     [rsp-8], eax             ; 上界（栈下，仅本地使用，不调用其他函数）
.loop:
    mov     eax, [rsp-8]
    cmp     ebp, eax
    jg      .done
    ; 今天新长出来的苹果：i = day-1
    mov     eax, ebp
    dec     eax
    cmp     eax, r13d
    jge     .noAdd
    movsxd  rdx, eax
    mov     r9d, [rbx + rdx*4]       ; apples[i]
    test    r9d, r9d
    jle     .noAdd
    mov     r10d, [r12 + rdx*4]      ; days[i]
    add     r10d, ebp                ; 过期日 = day + days[i] - 1
    dec     r10d
    cmp     r10d, 40000
    jg      .noAdd
    movsxd  r10, r10d
    add     [r14 + r10*4], r9d
    cmp     r10d, dword [rel maxex05]
    jle     .noAdd
    mov     [rel maxex05], r10d
.noAdd:
    ; 丢弃过期
.drops:
    cmp     r15d, ebp
    jge     .scan
    movsxd  rax, r15d
    mov     dword [r14 + rax*4], 0
    inc     r15d
    jmp     .drops
.scan:
.find:
    mov     eax, [rel maxex05]
    cmp     r15d, eax
    jg      .skip
    movsxd  rdx, r15d
    cmp     dword [r14 + rdx*4], 0
    jne     .eat
    inc     r15d
    jmp     .find
.skip:
    inc     ebp
    jmp     .loop
.eat:
    movsxd  rdx, r15d
    dec     dword [r14 + rdx*4]
    inc     r8d
    inc     ebp
    jmp     .loop
.done:
    mov     eax, r8d
    pop     rbp
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
