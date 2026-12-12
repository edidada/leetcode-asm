; LeetCode 4128. Weighted Range Sum Queries
; long long *rangeWeightedSum(int *nums, int n, int **queries, int queriesSize,
;                             int *queriesColSize, int *returnSize)
;
; 把加权和拆开：
;   sum_{i=l..r} (i-l+1) * nums[i]
;     = sum_{i=l..r} (i+1) * nums[i] - l * sum_{i=l..r} nums[i]
; 于是只需要两棵 1 基下标的树状数组：
;   fw1 维护 nums[i]，fw2 维护 (i+1) * nums[i]，
; 单点修改 + 前缀和查询都是 O(log n)。
;
; System V AMD64 ABI: rdi = nums, esi = n, rdx = queries,
;                     ecx = queriesSize, r8 = queriesColSize, r9 = returnSize

default rel

%define MAXN 100002

section .bss
align 8
fw1: resq MAXN
fw2: resq MAXN
out: resq 100000

section .text

; long long fw_sum(long long *t, int i) —— 前 i 项前缀和（1 基）
fw_sum:
    xor     eax, eax
.loop:
    test    esi, esi
    jle     .done
    movsxd  rcx, esi
    add     rax, qword [rdi + rcx*8]
    mov     edx, esi
    neg     edx
    and     edx, esi
    sub     esi, edx
    jmp     .loop
.done:
    ret

; void fw_add(long long *t, int n, int i, long long v) —— 位置 i 加上 v
fw_add:
.loop:
    cmp     edx, esi
    jg      .done
    movsxd  r8, edx
    add     qword [rdi + r8*8], rcx
    mov     r9d, edx
    neg     r9d
    and     r9d, edx
    add     edx, r9d
    jmp     .loop
.done:
    ret

global rangeWeightedSum
rangeWeightedSum:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 56
    ; [rsp+0] = idx, [rsp+8] = delta, [rsp+16] = l, [rsp+24] = r,
    ; [rsp+32] = s1, [rsp+40] = s2

    mov     rbx, rdi                ; nums
    mov     r12d, esi               ; n
    mov     r13, rdx                ; queries
    mov     r14d, ecx               ; queriesSize
    mov     r15, r9                 ; returnSize

    ; ---- 清空树状数组：调用间共享 .bss，必须先清零前 n+1 项 ----
    lea     rdi, [rel fw1]
    xor     eax, eax
    mov     ecx, r12d
    inc     ecx
    rep stosq
    lea     rdi, [rel fw2]
    mov     ecx, r12d
    inc     ecx
    rep stosq

    ; ---- 建树 ----
    xor     ebp, ebp
.build:
    cmp     ebp, r12d
    jge     .build_done
    movsxd  rax, ebp
    movsxd  rcx, dword [rbx + rax*4]        ; v
    lea     rdi, [rel fw1]
    mov     esi, r12d
    lea     edx, [rbp + 1]
    call    fw_add

    movsxd  rax, ebp
    movsxd  rcx, dword [rbx + rax*4]        ; v
    lea     r8, [rbp + 1]
    imul    rcx, r8                         ; v * (i+1)
    lea     rdi, [rel fw2]
    mov     esi, r12d
    lea     edx, [rbp + 1]
    call    fw_add

    inc     ebp
    jmp     .build
.build_done:

    ; ---- 处理查询 ----
    xor     ebp, ebp                ; 查询下标
    xor     r10d, r10d              ; 结果个数
.process:
    cmp     ebp, r14d
    jge     .process_done
    movsxd  rax, ebp
    mov     r11, qword [r13 + rax*8]        ; 当前查询行

    cmp     dword [r11], 1
    jne     .query

    ; ---- 类型 1：单点修改 ----
    mov     eax, dword [r11 + 4]            ; idx
    mov     dword [rsp], eax
    movsxd  rcx, eax
    movsxd  rsi, dword [rbx + rcx*4]        ; 旧值
    mov     edx, dword [r11 + 8]            ; 新值
    movsxd  rdx, edx
    mov     dword [rbx + rcx*4], edx
    sub     rdx, rsi                        ; 增量
    mov     qword [rsp + 8], rdx

    lea     rdi, [rel fw1]
    mov     esi, r12d
    mov     edx, dword [rsp]
    inc     edx
    mov     rcx, qword [rsp + 8]
    call    fw_add

    lea     rdi, [rel fw2]
    mov     esi, r12d
    mov     edx, dword [rsp]
    inc     edx
    mov     rcx, qword [rsp + 8]
    movsxd  rax, edx
    imul    rcx, rax                        ; 增量 * (idx+1)
    call    fw_add
    jmp     .next

.query:
    ; ---- 类型 2：加权区间和 ----
    mov     eax, dword [r11 + 4]            ; l
    mov     dword [rsp + 16], eax
    mov     ecx, dword [r11 + 8]            ; r
    mov     dword [rsp + 24], ecx

    lea     rdi, [rel fw1]
    lea     esi, [rcx + 1]
    call    fw_sum
    mov     qword [rsp + 32], rax

    lea     rdi, [rel fw1]
    mov     esi, dword [rsp + 16]
    call    fw_sum
    mov     rdx, qword [rsp + 32]
    sub     rdx, rax
    mov     qword [rsp + 32], rdx           ; s1

    lea     rdi, [rel fw2]
    mov     esi, dword [rsp + 24]
    inc     esi
    call    fw_sum
    mov     qword [rsp + 40], rax

    lea     rdi, [rel fw2]
    mov     esi, dword [rsp + 16]
    call    fw_sum
    mov     rdx, qword [rsp + 40]
    sub     rdx, rax                        ; s2
    movsxd  rcx, dword [rsp + 16]
    imul    rcx, qword [rsp + 32]
    sub     rdx, rcx                        ; s2 - l * s1

    movsxd  rax, r10d
    lea     rcx, [rel out]
    mov     qword [rcx + rax*8], rdx
    inc     r10d

.next:
    inc     ebp
    jmp     .process
.process_done:

    mov     dword [r15], r10d
    lea     rax, [rel out]

    add     rsp, 56
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
