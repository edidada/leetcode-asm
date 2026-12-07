; LeetCode 2747. Count Zero Request Servers
; int *countServers(int n, int **logs, int logsSize, int *logsColSize,
;                   int x, int *queries, int queriesSize, int *returnSize)
; 离线处理：把 logs 和 queries 分别按时间/查询值排序，再用滑动窗口维护
; 当前时间区间内收到过请求的服务器数量，答案为 n - 活跃服务器数。
;
; System V AMD64 ABI: edi = n, rsi = logs, edx = logsSize, rcx = logsColSize,
;                     r8d = x, r9 = queries, [rsp+8] = queriesSize,
;                     [rsp+16] = returnSize

default rel

section .bss
align 4
cs_server:  resd 100000
cs_time:    resd 100000
cs_qval:    resd 100000
cs_qidx:    resd 100000
cs_count:   resd 100001
cs_answer:  resd 100000

section .text
global countServers
countServers:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 8

    mov     r12d, edi               ; n
    mov     r13, rsi                ; logs
    mov     r14d, edx               ; logsSize
    mov     r15d, r8d               ; x
    mov     rbx, r9                 ; queries
    mov     ebp, dword [rsp + 64]   ; queriesSize
    mov     r10, qword [rsp + 72]   ; returnSize
    mov     qword [rsp], r10

    ; 复制 logs 到并行数组
    lea     r8, [rel cs_server]
    lea     r9, [rel cs_time]
    xor     ecx, ecx
.copy_logs:
    cmp     ecx, r14d
    jge     .copy_queries
    mov     rax, qword [r13 + rcx*8]
    mov     edx, dword [rax]
    mov     dword [r8 + rcx*4], edx
    mov     edx, dword [rax + 4]
    mov     dword [r9 + rcx*4], edx
    inc     ecx
    jmp     .copy_logs

.copy_queries:
    lea     r8, [rel cs_qval]
    lea     r9, [rel cs_qidx]
    xor     ecx, ecx
.copy_q:
    cmp     ecx, ebp
    jge     .sort
    mov     edx, dword [rbx + rcx*4]
    mov     dword [r8 + rcx*4], edx
    mov     dword [r9 + rcx*4], ecx
    inc     ecx
    jmp     .copy_q

.sort:
    lea     rdi, [rel cs_time]
    lea     rsi, [rel cs_server]
    mov     edx, r14d
    call    hsort
    lea     rdi, [rel cs_qval]
    lea     rsi, [rel cs_qidx]
    mov     edx, ebp
    call    hsort

    ; 清零每个服务器的计数
    lea     r8, [rel cs_count]
    xor     ecx, ecx
.zero_count:
    cmp     ecx, r12d
    jg      .slide_init
    mov     dword [r8 + rcx*4], 0
    inc     ecx
    jmp     .zero_count

.slide_init:
    lea     rbx, [rel cs_time]
    lea     r13, [rel cs_server]
    xor     r8d, r8d                ; left
    xor     r9d, r9d                ; right
    xor     r10d, r10d              ; 活跃服务器数
    xor     ecx, ecx                ; 查询下标

.qloop:
    cmp     ecx, ebp
    jge     .finish
    lea     rax, [rel cs_qval]
    mov     r11d, dword [rax + rcx*4] ; 当前查询值

    ; 把时间 <= q 的日志加入窗口
.expand:
    cmp     r9d, r14d
    jge     .shrink
    mov     eax, dword [rbx + r9*4]
    cmp     eax, r11d
    jg      .shrink
    mov     edx, dword [r13 + r9*4]
    lea     rax, [rel cs_count]
    mov     esi, dword [rax + rdx*4]
    test    esi, esi
    jnz     .exp_inc
    inc     r10d
.exp_inc:
    inc     esi
    mov     dword [rax + rdx*4], esi
    inc     r9d
    jmp     .expand

    ; 把时间 < q - x 的日志移出窗口
.shrink:
    mov     eax, r11d
    sub     eax, r15d               ; low = q - x
    cmp     r8d, r9d
    jge     .record
    mov     edx, dword [rbx + r8*4]
    cmp     edx, eax
    jge     .record
    mov     edx, dword [r13 + r8*4]
    lea     rsi, [rel cs_count]
    mov     edi, dword [rsi + rdx*4]
    dec     edi
    mov     dword [rsi + rdx*4], edi
    test    edi, edi
    jnz     .shr_next
    dec     r10d
.shr_next:
    inc     r8d
    jmp     .shrink

.record:
    mov     eax, r12d
    sub     eax, r10d               ; n - 活跃数
    lea     rdx, [rel cs_qidx]
    mov     esi, dword [rdx + rcx*4]
    lea     rdx, [rel cs_answer]
    mov     dword [rdx + rsi*4], eax
    inc     ecx
    jmp     .qloop

.finish:
    mov     rdx, qword [rsp]
    mov     dword [rdx], ebp
    lea     rax, [rel cs_answer]
    add     rsp, 8
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

; void hsort(int *keys, int *vals, int n)
; 对 keys 升序排序，同时同步移动 vals。
hsort:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15
    mov     rbx, rdi
    mov     r12, rsi
    mov     r13d, edx
    cmp     r13d, 2
    jl      .hs_done

    mov     r14d, r13d
    shr     r14d, 1
    dec     r14d
.hs_build:
    mov     rdi, rbx
    mov     rsi, r12
    mov     edx, r14d
    mov     ecx, r13d
    call    sift
    dec     r14d
    jns     .hs_build

    mov     r14d, r13d
    dec     r14d
.hs_extract:
    mov     eax, dword [rbx]
    mov     edx, dword [rbx + r14*4]
    mov     dword [rbx], edx
    mov     dword [rbx + r14*4], eax
    mov     eax, dword [r12]
    mov     edx, dword [r12 + r14*4]
    mov     dword [r12], edx
    mov     dword [r12 + r14*4], eax
    mov     rdi, rbx
    mov     rsi, r12
    xor     edx, edx
    mov     ecx, r14d
    call    sift
    dec     r14d
    jnz     .hs_extract

.hs_done:
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

; void sift(int *keys, int *vals, int root, int end)
; end 为开区间。
sift:
    mov     eax, edx
    mov     r8d, dword [rdi + rax*4]
    mov     r9d, dword [rsi + rax*4]
.sift_loop:
    lea     r10d, [rax*2 + 1]
    cmp     r10d, ecx
    jge     .sift_place
    lea     r11d, [r10 + 1]
    cmp     r11d, ecx
    jge     .sift_no_right
    mov     edx, dword [rdi + r10*4]
    cmp     dword [rdi + r11*4], edx
    jle     .sift_no_right
    mov     r10d, r11d
.sift_no_right:
    mov     edx, dword [rdi + r10*4]
    cmp     r8d, edx
    jge     .sift_place
    mov     dword [rdi + rax*4], edx
    mov     edx, dword [rsi + r10*4]
    mov     dword [rsi + rax*4], edx
    mov     eax, r10d
    jmp     .sift_loop
.sift_place:
    mov     dword [rdi + rax*4], r8d
    mov     dword [rsi + rax*4], r9d
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
