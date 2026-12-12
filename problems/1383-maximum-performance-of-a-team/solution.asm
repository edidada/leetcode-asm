; LeetCode 1383. Maximum Performance of a Team
; int maxPerformance(int n, int* speed, int speedSize, int* efficiency,
;                    int efficiencySize, int k)
;
; 把 (效率, 下标) 打包排序，按效率从大到小扫：
; 用一个容量为 k 的小根堆维护已选中的速度，堆和 * 当前效率 即为候选答案。

extern qsort

section .bss
align 16
pk83: resq 100005
hp83: resd 100005

section .text
; int cmp83(const void* a, const void* b)：按打包值降序
cmp83:
    mov     rax, [rdi]
    mov     rdx, [rsi]
    cmp     rax, rdx
    jg      .gt
    jl      .lt
    xor     eax, eax
    ret
.gt:
    mov     eax, -1
    ret
.lt:
    mov     eax, 1
    ret

global maxPerformance
maxPerformance:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 40

    mov     rbx, rsi                  ; speed
    mov     r12d, edx                 ; speedSize
    mov     r13, rcx                  ; efficiency
    mov     r14d, r9d                 ; k

    lea     r8, [rel pk83]
    xor     ecx, ecx
.p:
    cmp     ecx, r12d
    jge     .pd
    movsxd  rax, ecx
    movsxd  rdx, dword [r13 + rax*4]
    shl     rdx, 20
    or      rdx, rax
    mov     [r8 + rcx*8], rdx
    inc     ecx
    jmp     .p
.pd:
    lea     rdi, [rel pk83]
    movsxd  rsi, r12d
    mov     edx, 8
    lea     rcx, [rel cmp83]
    call    qsort wrt ..plt

    lea     r8, [rel pk83]
    lea     r9, [rel hp83]
    xor     r10d, r10d                ; 堆大小
    xor     r11, r11                  ; 速度和
    xor     r15, r15                  ; 答案
    xor     ebp, ebp                  ; i
.lp:
    cmp     ebp, r12d
    jge     .fin
    movsxd  rax, ebp
    mov     rdx, [r8 + rax*8]
    mov     rax, rdx
    and     rax, 0xFFFFF              ; 原始下标
    shr     rdx, 20                   ; 效率
    mov     [rsp], rdx
    mov     edi, [rbx + rax*4]        ; 速度
    cmp     r10d, r14d
    jge     .full
    ; 入堆（上浮）
    mov     esi, r10d
    inc     r10d
.su:
    test    esi, esi
    jz      .sud
    mov     eax, esi
    dec     eax
    shr     eax, 1
    mov     ecx, [r9 + rax*4]
    cmp     ecx, edi
    jle     .sud
    mov     [r9 + rsi*4], ecx
    mov     esi, eax
    jmp     .su
.sud:
    mov     [r9 + rsi*4], edi
    movsxd  rax, edi
    add     r11, rax
    jmp     .chk
.full:
    mov     eax, [r9]
    cmp     eax, edi
    jge     .chk
    movsxd  rcx, eax
    sub     r11, rcx
    movsxd  rcx, edi
    add     r11, rcx
    mov     [r9], edi
    xor     esi, esi
.sd:
    lea     ecx, [rsi + rsi]
    inc     ecx
    cmp     ecx, r10d
    jge     .sdd
    mov     edx, ecx
    inc     edx
    cmp     edx, r10d
    jge     .sdc
    mov     eax, [r9 + rdx*4]
    cmp     eax, [r9 + rcx*4]
    jge     .sdc
    mov     ecx, edx
.sdc:
    mov     eax, [r9 + rcx*4]
    cmp     eax, edi
    jge     .sdd
    mov     [r9 + rsi*4], eax
    mov     esi, ecx
    jmp     .sd
.sdd:
    mov     [r9 + rsi*4], edi
.chk:
    mov     rax, r11
    imul    rax, [rsp]
    cmp     rax, r15
    jle     .nx
    mov     r15, rax
.nx:
    inc     ebp
    jmp     .lp
.fin:
    mov     rax, r15
    xor     edx, edx
    mov     rcx, 1000000007
    div     rcx
    mov     rax, rdx
    add     rsp, 40
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
