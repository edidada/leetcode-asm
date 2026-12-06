; LeetCode 1817. Finding the Users Active Minutes
; int *findingUsersActiveMinutes(int **logs, int logsSize, int *logsColSize,
;                                int k, int *returnSize)
; 把 (用户 id, 分钟) 编码成 64 位整数并排序，统计每个用户的唯一分钟数，
; 再按“活跃分钟数”分桶计数。返回静态数组。
;
; System V AMD64 ABI: rdi = logs, esi = logsSize, rdx = logsColSize,
;                     ecx = k, r8 = returnSize

default rel

section .bss
align 8
active_keys:
    resq 100005
align 4
active_counts:
    resd 100005
active_ans:
    resd 100005

section .text
global findingUsersActiveMinutes
findingUsersActiveMinutes:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15
    mov     r12, rdi                ; logs
    mov     r13d, esi               ; logsSize
    mov     r14d, ecx               ; k
    mov     rbx, r8                 ; returnSize
    lea     r15, [rel active_keys]

    ; 清空桶 0..k
    lea     rdx, [rel active_counts]
    xor     ecx, ecx
.zero:
    cmp     ecx, r14d
    jg      .zero_done
    mov     dword [rdx + rcx*4], 0
    inc     ecx
    jmp     .zero
.zero_done:

    ; 构造 key = (id << 32) | minute
    xor     ecx, ecx
.build:
    cmp     ecx, r13d
    jge     .sorted
    mov     rax, [r12 + rcx*8]
    mov     edx, [rax]              ; id
    mov     esi, [rax + 4]          ; minute
    mov     rax, rdx
    shl     rax, 32
    or      rax, rsi
    mov     [r15 + rcx*8], rax
    inc     ecx
    jmp     .build

.sorted:
    mov     rdi, r15
    mov     esi, r13d
    call    heap_sort_i64

    xor     r8d, r8d                ; 索引
    xor     r9d, r9d                ; 上一个用户 id
    xor     r10d, r10d              ; 当前用户唯一分钟数
    xor     r11d, r11d              ; 上一分钟
.scan:
    cmp     r8d, r13d
    jge     .scan_done
    mov     rax, [r15 + r8*8]
    mov     rcx, rax
    shr     rcx, 32                 ; id
    test    r8d, r8d
    jz      .new_user
    cmp     ecx, r9d
    jne     .close_user
    cmp     eax, r11d
    je      .next
    inc     r10d
    mov     r11d, eax
    jmp     .next

.close_user:
    cmp     r10d, r14d
    jg      .new_user               ; 超过 k 的用户没有对应桶
    lea     rdx, [rel active_counts]
    inc     dword [rdx + r10*4]
.new_user:
    mov     r9d, ecx
    mov     r11d, eax
    mov     r10d, 1
.next:
    inc     r8d
    jmp     .scan

.scan_done:
    test    r13d, r13d
    jz      .build_ans
    cmp     r10d, r14d
    jg      .build_ans
    lea     rdx, [rel active_counts]
    inc     dword [rdx + r10*4]

.build_ans:
    lea     rdx, [rel active_counts]
    lea     rsi, [rel active_ans]
    xor     ecx, ecx
.ans_loop:
    cmp     ecx, r14d
    jge     .done
    mov     eax, [rdx + rcx*4 + 4]  ; 唯一分钟数 = j+1 的用户数
    mov     [rsi + rcx*4], eax
    inc     ecx
    jmp     .ans_loop

.done:
    mov     [rbx], r14d
    mov     rax, rsi
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

; void heap_sort_i64(long *a, int n)
heap_sort_i64:
    cmp     esi, 2
    jl      .ret
    push    rbx
    push    r12
    push    r13
    mov     rbx, rdi
    mov     r12d, esi

    mov     r13d, esi
    shr     r13d, 1
    dec     r13d
.build:
    mov     rdi, rbx
    mov     esi, r13d
    mov     edx, r12d
    call    sift_down_i64
    dec     r13d
    jns     .build

    mov     r13d, r12d
    dec     r13d
.extract:
    mov     rax, [rbx]
    mov     rcx, [rbx + r13*8]
    mov     [rbx], rcx
    mov     [rbx + r13*8], rax
    mov     rdi, rbx
    xor     esi, esi
    mov     edx, r13d
    call    sift_down_i64
    dec     r13d
    jnz     .extract

    pop     r13
    pop     r12
    pop     rbx
.ret:
    ret

; void sift_down_i64(long *a, int start, int end)  end 为开区间
sift_down_i64:
    mov     eax, esi
    mov     r8, [rdi + rax*8]
.loop:
    lea     ecx, [rax*2 + 1]
    cmp     ecx, edx
    jge     .place
    lea     r9d, [rcx + 1]
    cmp     r9d, edx
    jge     .no_right
    mov     r10, [rdi + rcx*8]
    mov     r11, [rdi + r9*8]
    cmp     r11, r10
    jle     .no_right
    mov     ecx, r9d
.no_right:
    mov     r9, [rdi + rcx*8]
    cmp     r8, r9
    jge     .place
    mov     [rdi + rax*8], r9
    mov     eax, ecx
    jmp     .loop
.place:
    mov     [rdi + rax*8], r8
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
