; LeetCode 3890. Integers With Multiple Sum of Two Cubes
; int *findGoodIntegers(int n, int *returnSize)
; 枚举起 1 <= a <= b 的所有 a^3 + b^3 <= n，把和登记进表；
; 排序后统计每个和出现的次数，出现 >= 2 次的就是 good。
;
; 说明：为遵守本仓库「不动态分配」的约定，返回值放在静态缓冲区；
; 上游调用方在测试里只读不写，不做 free。
;
; System V AMD64 ABI: edi = n, rsi = returnSize

default rel

section .bss
align 8
gi_sums:    resd 1000000
gi_out:     resd 100000

section .text
sift_int:
    lea     eax, [r9 + r9 + 1]
    cmp     eax, r10d
    jge     .done
    lea     edx, [rax + 1]
    cmp     edx, r10d
    jge     .cmp
    mov     ecx, [rdi + rax*4]
    mov     r11d, [rdi + rdx*4]
    cmp     ecx, r11d
    jge     .cmp
    mov     eax, edx
.cmp:
    mov     ecx, [rdi + rax*4]
    mov     edx, [rdi + r9*4]
    cmp     edx, ecx
    jge     .done
    mov     [rdi + r9*4], ecx
    mov     [rdi + rax*4], edx
    mov     r9d, eax
    jmp     sift_int
.done:
    ret

sort_ints:
    push    rbx
    mov     r8d, esi
    shr     r8d, 1
    dec     r8d
.build:
    test    r8d, r8d
    js      .prep
    mov     r9d, r8d
    mov     r10d, esi
    call    sift_int
    dec     r8d
    jmp     .build
.prep:
    mov     r8d, esi
    dec     r8d
.extract:
    test    r8d, r8d
    jle     .fin
    mov     eax, [rdi]
    mov     ecx, [rdi + r8*4]
    mov     [rdi], ecx
    mov     [rdi + r8*4], eax
    xor     r9d, r9d
    mov     r10d, r8d
    call    sift_int
    dec     r8d
    jmp     .extract
.fin:
    pop     rbx
    ret

global findGoodIntegers
findGoodIntegers:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15

    mov     r12d, edi               ; n
    mov     r13, rsi                ; returnSize
    lea     r14, [rel gi_sums]
    xor     r15d, r15d              ; 计数
    mov     ecx, 1                  ; b = 1
.outer:
    movsxd  rax, ecx
    imul    rax, rax
    imul    rax, rcx
    cmp     rax, r12                ; b^3 > n 则停（a >= 1 已无解）
    jg      .sort
    mov     r8d, 1                  ; a = 1
.inner:
    cmp     r8d, ecx
    jg      .nextb
    movsxd  rdx, r8d
    imul    rdx, rdx
    imul    rdx, r8
    add     rdx, rax
    cmp     rdx, r12
    jg      .nextb                 ; a 变大和只会更大
    movsxd  rbx, r15d
    mov     [r14 + rbx*4], edx
    inc     r15d
    inc     r8d
    jmp     .inner
.nextb:
    inc     ecx
    jmp     .outer
.sort:
    mov     rdi, r14
    mov     esi, r15d
    test    esi, esi
    jz      .empty
    call    sort_ints
    lea     rbx, [rel gi_out]
    mov     r9d, 0                 ; 输出个数
    xor     ecx, ecx
.group:
    cmp     ecx, r15d
    jge     .fin
    movsxd  rax, ecx
    mov     edx, [r14 + rax*4]
    xor     r8d, r8d
.cnt:
    cmp     ecx, r15d
    jge     .put
    movsxd  rax, ecx
    cmp     edx, [r14 + rax*4]
    jne     .put
    inc     r8d
    inc     ecx
    jmp     .cnt
.put:
    cmp     r8d, 2
    jl      .group
    movsxd  rax, r9d
    mov     [rbx + rax*4], edx
    inc     r9d
    jmp     .group
.fin:
    mov     dword [r13], r9d
    mov     rax, rbx
    jmp     .out
.empty:
    mov     dword [r13], 0
    lea     rax, [rel gi_out]
.out:
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits