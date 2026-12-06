; LeetCode 1906. Minimum Absolute Difference Queries
; int *minDifference(int *nums, int numsSize, int **queries, int queriesSize,
;                    int *queriesColSize, int *returnSize)
; 值域为 1..100。预处理每个取值 v 的前缀出现次数，查询 [l, r] 时对
; 1..100 扫描，利用前缀差判断 v 是否出现，并计算相邻出现值的最小间隔。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize, rdx = queries,
;                     ecx = queriesSize, r8 = queriesColSize,
;                     r9 = returnSize, 返回值 rax

default rel

section .bss
align 8
mq_returnsize:
    resq 1
align 4
mq_prefix:
    resd 10000100
mq_result:
    resd 100001

section .text
global minDifference
minDifference:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15

    mov     rbx, rdi                ; nums
    mov     ebp, esi                ; n
    mov     r14, rdx                ; queries
    mov     r15d, ecx               ; queriesSize
    mov     qword [rel mq_returnsize], r9

    lea     r12, [rel mq_prefix]
    mov     eax, ebp
    inc     eax
    shl     eax, 2
    mov     r13d, eax               ; 每个取值一行，行跨度（字节）

    ; 对每个取值 v = 1..100 建立前缀计数
    mov     r8d, 1
.vloop:
    cmp     r8d, 100
    jg      .queries
    mov     eax, r8d
    dec     eax
    imul    eax, r13d
    lea     rdx, [r12 + rax]        ; 第 v 行起点
    mov     dword [rdx], 0
    xor     r10d, r10d              ; 累计次数
    xor     r9d, r9d                ; i
.iloop:
    cmp     r9d, ebp
    jge     .vnext
    mov     eax, dword [rbx + r9*4]
    cmp     eax, r8d
    jne     .not_v
    inc     r10d
.not_v:
    mov     dword [rdx + r9*4 + 4], r10d
    inc     r9d
    jmp     .iloop
.vnext:
    inc     r8d
    jmp     .vloop

.queries:
    xor     r11d, r11d              ; 查询下标
.qloop:
    cmp     r11d, r15d
    jge     .done
    mov     rax, qword [r14 + r11*8]
    mov     r8d, dword [rax]        ; l
    mov     r9d, dword [rax + 4]    ; r

    mov     esi, -1                 ; 上一个出现的值
    mov     edi, 101                ; 最小间隔
    xor     ecx, ecx                ; v - 1
.vinner:
    cmp     ecx, 100
    jge     .qdone
    mov     eax, ecx
    imul    eax, r13d
    lea     rdx, [r12 + rax]
    mov     eax, dword [rdx + r9*4 + 4]
    sub     eax, dword [rdx + r8*4]
    test    eax, eax
    jle     .vnext2

    lea     eax, [rcx + 1]          ; 当前值 v
    test    esi, esi
    js      .set_last
    mov     edx, eax
    sub     edx, esi
    cmp     edx, edi
    jge     .set_last
    mov     edi, edx
.set_last:
    mov     esi, eax
.vnext2:
    inc     ecx
    jmp     .vinner

.qdone:
    cmp     edi, 101
    jne     .store
    mov     edi, -1
.store:
    lea     rax, [rel mq_result]
    mov     dword [rax + r11*4], edi
    inc     r11d
    jmp     .qloop

.done:
    mov     rax, qword [rel mq_returnsize]
    mov     dword [rax], r15d
    lea     rax, [rel mq_result]

    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
