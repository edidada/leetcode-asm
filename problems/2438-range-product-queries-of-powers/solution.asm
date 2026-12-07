; LeetCode 2438. Range Product Queries of Powers
; int *productQueries(int n, int **queries, int queriesSize,
;                     int *queriesColSize, int *returnSize)
; 把 n 拆成若干个 2 的幂，再对每个查询区间求乘积并取模 1e9+7。
;
; System V AMD64 ABI: edi = n, rsi = queries, edx = queriesSize,
;                    rcx = queriesColSize, r8 = returnSize, 返回值 rax

default rel

%define MOD 1000000007

section .bss
align 8
pq_powers:
    resd 32
pq_result:
    resd 100005

section .text
global productQueries
productQueries:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 8
    mov     qword [rsp], r8         ; 保存 returnSize 指针

    mov     r12, rsi                ; queries
    mov     r13d, edx               ; queriesSize
    lea     rbp, [rel pq_powers]
    lea     r14, [rel pq_result]

    ; 按位拆出 2 的幂
    xor     r15d, r15d
    xor     ecx, ecx
.powers:
    cmp     ecx, 31
    jge     .query_setup
    bt      edi, ecx
    jnc     .power_next
    mov     eax, 1
    shl     eax, cl
    mov     dword [rbp + r15 * 4], eax
    inc     r15d
.power_next:
    inc     ecx
    jmp     .powers

.query_setup:
    xor     ebx, ebx                ; 查询下标
.query_loop:
    cmp     ebx, r13d
    jge     .done
    mov     r8, qword [r12 + rbx * 8]
    mov     r9d, dword [r8]         ; l
    mov     r10d, dword [r8 + 4]    ; r

    mov     eax, 1                  ; 区间乘积
.range:
    cmp     r9d, r10d
    jg      .store
    mov     edx, dword [rbp + r9 * 4]
    imul    rax, rdx
    xor     edx, edx
    mov     r11, MOD
    div     r11
    mov     rax, rdx
    inc     r9d
    jmp     .range

.store:
    mov     dword [r14 + rbx * 4], eax
    inc     ebx
    jmp     .query_loop

.done:
    mov     rax, qword [rsp]
    mov     dword [rax], r13d
    mov     rax, r14
    add     rsp, 8
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
