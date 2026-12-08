; LeetCode 3218. Minimum Cost for Cutting Cake I
; int minimumCost(int m, int n, int *horizontalCut, int horizontalCutSize,
;                 int *verticalCut, int verticalCutSize)
; 排序后从大到小贪心切割：切横线时乘当前竖块数，切竖线时乘当前横块数。
; 大代价的切法应尽早进行，以减少它被重复计算的次数。

default rel

section .bss
align 8
cc_h:
    resd 100000
cc_v:
    resd 100000

section .text
global minimumCost
minimumCost:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15

    mov     rbx, rdx                ; 横向切割源
    mov     rbp, r8                 ; 纵向切割源
    mov     r14d, ecx               ; 横向数量
    mov     r15d, r9d               ; 纵向数量
    lea     r12, [rel cc_h]
    lea     r13, [rel cc_v]

    lea     rdi, [rel cc_h]
    mov     ecx, 100000
    xor     eax, eax
    rep stosd
    lea     rdi, [rel cc_v]
    mov     ecx, 100000
    xor     eax, eax
    rep stosd

    xor     ecx, ecx
.copy_h:
    cmp     ecx, r14d
    jge     .copy_v_init
    mov     eax, dword [rbx + rcx * 4]
    mov     dword [r12 + rcx * 4], eax
    inc     ecx
    jmp     .copy_h
.copy_v_init:
    xor     ecx, ecx
.copy_v:
    cmp     ecx, r15d
    jge     .sort
    mov     eax, dword [rbp + rcx * 4]
    mov     dword [r13 + rcx * 4], eax
    inc     ecx
    jmp     .copy_v
.sort:
    mov     rdi, r12
    mov     esi, r14d
    call    hs_sort
    mov     rdi, r13
    mov     esi, r15d
    call    hs_sort

    mov     ebx, r14d
    dec     ebx                     ; 横向下标
    mov     ebp, r15d
    dec     ebp                     ; 纵向下标
    mov     r8d, 1                  ; 横块数
    mov     r9d, 1                  ; 竖块数
    xor     eax, eax                ; 总代价
.greedy:
    test    ebx, ebx
    js      .only_v
    test    ebp, ebp
    js      .take_h
    mov     edx, dword [r12 + rbx * 4]
    cmp     edx, dword [r13 + rbp * 4]
    jg      .take_h
.take_v:
    mov     edx, dword [r13 + rbp * 4]
    movsxd  rdx, edx
    movsxd  r10, r8d
    imul    rdx, r10
    add     rax, rdx
    inc     r9d
    dec     ebp
    jmp     .greedy
.only_v:
    test    ebp, ebp
    js      .done
    jmp     .take_v
.take_h:
    mov     edx, dword [r12 + rbx * 4]
    movsxd  rdx, edx
    movsxd  r10, r9d
    imul    rdx, r10
    add     rax, rdx
    inc     r8d
    dec     ebx
    jmp     .greedy
.done:
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

; 堆排序：升序排列 int 数组
; rdi = base, esi = n
hs_sort:
    push    rbx
    push    r12
    push    r13
    mov     rbx, rdi
    mov     r12d, esi
    mov     r13d, r12d
    shr     r13d, 1
.build:
    test    r13d, r13d
    jz      .extract_init
    dec     r13d
    mov     rdi, rbx
    mov     esi, r12d
    mov     edx, r13d
    call    hs_sift
    jmp     .build
.extract_init:
    mov     r13d, r12d
    dec     r13d
.extract:
    cmp     r13d, 0
    jle     .hdone
    mov     eax, dword [rbx]
    mov     ecx, dword [rbx + r13 * 4]
    mov     dword [rbx], ecx
    mov     dword [rbx + r13 * 4], eax
    mov     rdi, rbx
    mov     esi, r13d
    xor     edx, edx
    call    hs_sift
    dec     r13d
    jmp     .extract
.hdone:
    pop     r13
    pop     r12
    pop     rbx
    ret

hs_sift:
    mov     r8d, edx
.sloop:
    mov     r9d, r8d
    add     r9d, r9d
    inc     r9d
    cmp     r9d, esi
    jge     .sret
    mov     r10d, r9d
    mov     r11d, r9d
    inc     r11d
    cmp     r11d, esi
    jge     .cmp
    mov     eax, dword [rdi + r11 * 4]
    cmp     eax, dword [rdi + r9 * 4]
    jle     .cmp
    mov     r10d, r11d
.cmp:
    mov     eax, dword [rdi + r10 * 4]
    cmp     eax, dword [rdi + r8 * 4]
    jle     .sret
    mov     ecx, dword [rdi + r8 * 4]
    mov     dword [rdi + r8 * 4], eax
    mov     dword [rdi + r10 * 4], ecx
    mov     r8d, r10d
    jmp     .sloop
.sret:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
