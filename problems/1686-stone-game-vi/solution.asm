; LeetCode 1686. Stone Game VI
; int stoneGameVI(int *aliceValues, int aliceValuesSize,
;                 int *bobValues, int bobValuesSize)
; 按 a[i]+b[i] 从大到小排序，Alice 取偶数位、Bob 取奇数位，
; 比较 Alice 的 a 之和与 Bob 的 b 之和。
;
; System V AMD64 ABI: rdi = aliceValues, rsi = bobValues, edx = n

default rel

section .bss
align 8
sg_key:
    resq 100000

section .text
; rdi = 数组基址, esi = 起始下标, edx = 堆大小
sg_sift:
.loop:
    lea     eax, [rsi*2 + 1]        ; 左孩子
    cmp     eax, edx
    jge     .done
    lea     ecx, [rax + 1]          ; 右孩子
    cmp     ecx, edx
    jge     .compare
    mov     r8, [rdi + rax*8]
    mov     r9, [rdi + rcx*8]
    cmp     r9, r8
    jle     .compare
    mov     eax, ecx                ; 选较大的孩子
.compare:
    mov     r8, [rdi + rsi*8]
    mov     r9, [rdi + rax*8]
    cmp     r8, r9
    jge     .done
    mov     [rdi + rsi*8], r9
    mov     [rdi + rax*8], r8
    mov     esi, eax
    jmp     .loop
.done:
    ret

global stoneGameVI
stoneGameVI:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15

    mov     r12, rdi                ; aliceValues
    mov     r13, rdx                ; bobValues
    mov     r14d, esi               ; n
    lea     rdi, [rel sg_key]

    xor     ecx, ecx
.build:
    cmp     ecx, r14d
    jge     .heapify
    mov     eax, [r12 + rcx*4]
    mov     edx, [r13 + rcx*4]
    add     eax, edx                ; sum
    mov     r8d, eax
    shl     r8, 32
    mov     r9d, ecx
    or      r8, r9                  ; key = (sum << 32) | index
    mov     [rdi + rcx*8], r8
    inc     ecx
    jmp     .build

.heapify:
    mov     edx, r14d
    mov     r15d, edx
    sar     r15d, 1
    dec     r15d
.heap_loop:
    test    r15d, r15d
    js      .sort_start
    mov     esi, r15d
    call    sg_sift
    dec     r15d
    jmp     .heap_loop

.sort_start:
    mov     r15d, r14d
    dec     r15d
.sort_loop:
    test    r15d, r15d
    jle     .score
    mov     rax, [rdi]
    mov     rcx, [rdi + r15*8]
    mov     [rdi], rcx
    mov     [rdi + r15*8], rax
    xor     esi, esi
    mov     edx, r15d
    call    sg_sift
    dec     r15d
    jmp     .sort_loop

.score:
    xor     r8d, r8d                ; Alice 得分
    xor     r9d, r9d                ; Bob 得分
    mov     ecx, r14d
    dec     ecx
    xor     r10d, r10d              ; 0 = Alice, 1 = Bob
.score_loop:
    test    ecx, ecx
    js      .compare
    mov     rax, [rdi + rcx*8]
    mov     r11d, eax               ; 原始下标
    test    r10d, r10d
    jnz     .bob
    add     r8d, [r12 + r11*4]
    jmp     .next
.bob:
    add     r9d, [r13 + r11*4]
.next:
    xor     r10d, 1
    dec     ecx
    jmp     .score_loop

.compare:
    cmp     r8d, r9d
    je      .tie
    jl      .bob_win
    mov     eax, 1
    jmp     .out
.bob_win:
    mov     eax, -1
    jmp     .out
.tie:
    xor     eax, eax
.out:
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
