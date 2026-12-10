; LeetCode 1202. Smallest String With Swaps
; char* smallestStringWithSwaps(char* s, int** pairs, int pairsSize, int* pairsColSize)
;
; 能互相交换的下标构成连通块（并查集）。每个连通块内的字符可以任意重排，
; 因此把块内字符按字典序升序填回块内的下标（下标升序）即得最小串。

extern strlen

section .bss
align 8
sw_parent: resd 100005
sw_cnt:    resd 2600130

section .text

; edi = 下标 -> eax = 根（带路径压缩）
sw_find:
    lea     rdx, [rel sw_parent]
    mov     eax, edi
.w1:
    mov     ecx, [rdx + rax*4]
    cmp     ecx, eax
    je      .root
    mov     eax, ecx
    jmp     .w1
.root:
    mov     ecx, edi
.w2:
    cmp     ecx, eax
    je      .done
    mov     r8d, [rdx + rcx*4]
    mov     [rdx + rcx*4], eax
    mov     ecx, r8d
    jmp     .w2
.done:
    ret

global smallestStringWithSwaps
smallestStringWithSwaps:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 40

    mov     rbx, rdi                  ; s
    mov     [rsp], rsi                ; pairs
    mov     [rsp + 8], edx            ; pairsSize
    call    strlen wrt ..plt
    mov     r12d, eax                 ; n

    ; 并查集初始化
    lea     r13, [rel sw_parent]
    xor     ecx, ecx
.i1:
    cmp     ecx, r12d
    jge     .i1d
    mov     [r13 + rcx*4], ecx
    inc     ecx
    jmp     .i1
.i1d:
    ; 合并
    mov     rsi, [rsp]
    mov     ecx, [rsp + 8]
    xor     r15d, r15d
.u1:
    cmp     r15d, ecx
    jge     .u1d
    movsxd  rax, r15d
    mov     rax, [rsi + rax*8]
    mov     [rsp + 16], rsi
    mov     [rsp + 24], ecx
    mov     edi, [rax]
    mov     ebp, [rax + 4]
    call    sw_find
    mov     r14d, eax                 ; ra
    mov     edi, ebp
    call    sw_find
    mov     rsi, [rsp + 16]
    mov     ecx, [rsp + 24]
    cmp     r14d, eax
    je      .un
    mov     [r13 + r14*4], eax
.un:
    inc     r15d
    jmp     .u1
.u1d:
    ; 清空计数
    lea     r14, [rel sw_cnt]
    mov     eax, r12d
    imul    eax, 26
    mov     ecx, eax
    xor     eax, eax
    mov     rdi, r14
    rep stosd

    ; 统计每个根下的字符
    xor     r15d, r15d
.c1:
    cmp     r15d, r12d
    jge     .c1d
    mov     edi, r15d
    call    sw_find
    mov     ecx, eax
    imul    ecx, 26
    movsxd  rdx, r15d
    movzx   eax, byte [rbx + rdx]
    sub     eax, 97
    add     ecx, eax
    movsxd  rcx, ecx
    inc     dword [r14 + rcx*4]
    inc     r15d
    jmp     .c1
.c1d:
    ; 按下标升序回填最小可用字符
    xor     r15d, r15d
.f1:
    cmp     r15d, r12d
    jge     .f1d
    mov     edi, r15d
    call    sw_find
    imul    eax, 26
    movsxd  rcx, eax
    xor     edx, edx
.f2:
    cmp     dword [r14 + rcx*4], 0
    jg      .f2d
    inc     edx
    inc     ecx
    jmp     .f2
.f2d:
    dec     dword [r14 + rcx*4]
    add     edx, 97
    movsxd  rax, r15d
    mov     [rbx + rax], dl
    inc     r15d
    jmp     .f1
.f1d:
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