; LeetCode 1235. Maximum Profit in Job Scheduling
; int jobScheduling(int* startTime, int* endTime, int* profit, int n)
;
; 每个 job 打成 4 个 int：[start, end, profit, dp]
; 按 end 升序排序，然后 dp[i] = max(dp[i-1], profit[i] + dp[j])
; 其中 j 是 end[j] <= start[i] 的最后一个下标（二分查找）。

extern qsort
extern malloc

section .text

; int job_cmp(const void* a, const void* b) —— 比较 end 字段（偏移 4）
job_cmp:
    mov     edx, [rdi+4]
    mov     ecx, [rsi+4]
    xor     eax, eax
    cmp     edx, ecx
    je      .r
    mov     eax, 1
    jg      .r
    mov     eax, -1
.r:
    ret

global jobScheduling
jobScheduling:
    push    rbp
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 8

    mov     rbx, rdi                  ; startTime
    mov     r12, rsi                  ; endTime
    mov     r13, rdx                  ; profit
    mov     r14d, ecx                 ; n

    movsxd  rdi, r14d
    shl     rdi, 4
    call    malloc wrt ..plt
    mov     r15, rax

    xor     edx, edx                  ; 字节偏移
    xor     ecx, ecx
.fill:
    cmp     ecx, r14d
    jge     .sort
    mov     eax, [rbx + rcx*4]
    mov     [r15 + rdx], eax
    mov     eax, [r12 + rcx*4]
    mov     [r15 + rdx + 4], eax
    mov     eax, [r13 + rcx*4]
    mov     [r15 + rdx + 8], eax
    mov     dword [r15 + rdx + 12], 0
    add     rdx, 16
    inc     ecx
    jmp     .fill

.sort:
    mov     rdi, r15
    movsxd  rsi, r14d
    mov     edx, 16
    lea     rcx, [rel job_cmp]
    call    qsort wrt ..plt

    xor     ecx, ecx                  ; i
    xor     r11d, r11d                ; dp[i-1]
.dp:
    cmp     ecx, r14d
    jge     .fin
    movsxd  rax, ecx
    shl     rax, 4
    lea     rbx, [r15 + rax]          ; &jobs[i]

    xor     r8d, r8d                  ; lo
    lea     r9d, [ecx-1]              ; hi
    mov     r10d, -1                  ; best j
.bs:
    cmp     r8d, r9d
    jg      .bsd
    lea     ebp, [r8d + r9d]
    sar     ebp, 1
    movsxd  rax, ebp
    shl     rax, 4
    mov     edx, [r15 + rax + 4]      ; end[mid]
    cmp     edx, [rbx]                ; <= start[i]
    jg      .bhi
    mov     r10d, ebp
    lea     r8d, [rbp + 1]
    jmp     .bs
.bhi:
    lea     r9d, [rbp - 1]
    jmp     .bs
.bsd:
    mov     eax, [rbx + 8]            ; profit[i]
    test    r10d, r10d
    js      .cand
    movsxd  rdx, r10d
    shl     rdx, 4
    add     eax, [r15 + rdx + 12]     ; + dp[j]
.cand:
    cmp     eax, r11d
    jge     .setv
    mov     eax, r11d
.setv:
    mov     [rbx + 12], eax
    mov     r11d, eax
    inc     ecx
    jmp     .dp

.fin:
    mov     eax, r11d
    add     rsp, 8
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    pop     rbp
    ret

section .note.GNU-stack noalloc noexec nowrite progbits