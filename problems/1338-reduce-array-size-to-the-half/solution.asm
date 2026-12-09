; LeetCode 1338. Reduce Array Size to The Half
; int minSetSize(int *arr, int arrSize)
; 统计每个值出现次数，按次数降序贪心删除，直到删掉的元素数不少于一半。
;
; System V AMD64 ABI: rdi = arr, esi = arrSize

default rel

%define VMAX 100001

section .bss
align 4
rh_cnt:  resd VMAX
rh_freq: resd VMAX

section .text
global minSetSize
minSetSize:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15

    mov     r12, rdi
    mov     r13d, esi               ; n
    lea     rdi, [rel rh_cnt]
    xor     eax, eax
    mov     ecx, VMAX
    rep     stosd
    xor     ecx, ecx
.count:
    cmp     ecx, r13d
    jge     .build
    movsxd  rax, ecx
    mov     edx, [r12 + rax*4]
    lea     rdi, [rel rh_cnt]
    inc     dword [rdi + rdx*4]
    inc     ecx
    jmp     .count
.build:
    ; 收集非零频次
    lea     rsi, [rel rh_freq]
    lea     rdi, [rel rh_cnt]
    xor     ecx, ecx                ; 值
    xor     r14d, r14d              ; 频次个数
.fill:
    cmp     ecx, VMAX
    jge     .sorted
    mov     eax, [rdi + rcx*4]
    test    eax, eax
    jz      .fillnext
    movsxd  rdx, r14d
    mov     [rsi + rdx*4], eax
    inc     r14d
.fillnext:
    inc     ecx
    jmp     .fill
.sorted:
    ; 频次降序插入排序
    mov     r8d, 1
.sout:
    cmp     r8d, r14d
    jge     .greedy
    movsxd  rax, r8d
    mov     r9d, [rsi + rax*4]
    mov     ecx, r8d
.sshift:
    test    ecx, ecx
    jle     .splace
    movsxd  rax, ecx
    mov     r10d, [rsi + rax*4 - 4]
    cmp     r10d, r9d
    jge     .splace
    mov     [rsi + rax*4], r10d
    dec     ecx
    jmp     .sshift
.splace:
    movsxd  rax, ecx
    mov     [rsi + rax*4], r9d
    inc     r8d
    jmp     .sout
.greedy:
    mov     eax, r13d
    inc     eax
    shr     eax, 1                  ; 目标：删掉至少 ceil(n/2)
    xor     ecx, ecx                ; 已删
    xor     ebp, ebp                ; 集合大小
    xor     edx, edx                ; 索引
.gloop:
    cmp     ecx, eax
    jge     .out
    movsxd  r8, edx
    mov     r9d, [rsi + r8*4]
    add     ecx, r9d
    inc     ebp
    inc     edx
    jmp     .gloop
.out:
    mov     eax, ebp
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits