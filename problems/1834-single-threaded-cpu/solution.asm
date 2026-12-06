; LeetCode 1834. Single-Threaded CPU
; int *getOrder(int **tasks, int tasksSize, int *tasksColSize, int *returnSize)
; 先按入队时间排序任务；用按 (处理时间, 原下标) 排序的小根堆模拟 CPU。
; 时间推进时把已到达的任务入堆，取出堆顶执行。返回静态数组。
;
; System V AMD64 ABI: rdi = tasks, esi = tasksSize, rdx = tasksColSize,
;                     rcx = returnSize

default rel

section .bss
align 8
cpu_sorted:
    resq 100001
cpu_heap:
    resq 100001
align 4
cpu_order:
    resd 100000

section .text
global getOrder
getOrder:
    mov     [rcx], esi
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r15
    sub     rsp, 32
    mov     r12, rdi                ; tasks
    mov     r13d, esi               ; n
    lea     r15, [rel cpu_sorted]

    ; key = (enqueueTime << 32) | index
    xor     ecx, ecx
.build:
    cmp     ecx, r13d
    jge     .sorted
    mov     rax, [r12 + rcx*8]
    mov     edx, [rax]              ; enqueue
    mov     rax, rdx
    shl     rax, 32
    or      rax, rcx
    mov     [r15 + rcx*8], rax
    inc     ecx
    jmp     .build

.sorted:
    mov     rdi, r15
    mov     esi, r13d
    call    heap_sort_i64

    lea     rbx, [rel cpu_heap]
    lea     rbp, [rel cpu_order]
    mov     dword [rsp], 0          ; si：排序后位置
    mov     dword [rsp + 8], 0      ; hc：堆大小
    mov     dword [rsp + 16], 0     ; out：答案数量
    mov     qword [rsp + 24], 0     ; time

.process:
    mov     eax, [rsp + 16]
    cmp     eax, r13d
    jge     .done

    ; 堆为空时，时间快进到下一个任务的入队时间
    cmp     dword [rsp + 8], 0
    jne     .push_ready
    mov     ecx, [rsp]
    cmp     ecx, r13d
    jge     .push_ready
    mov     rax, [r15 + rcx*8]
    shr     rax, 32
    cmp     rax, [rsp + 24]
    jle     .push_ready
    mov     [rsp + 24], rax

.push_ready:
.push_loop:
    mov     ecx, [rsp]
    cmp     ecx, r13d
    jge     .pop
    mov     rax, [r15 + rcx*8]
    mov     rdx, rax
    shr     rdx, 32                 ; enqueue
    cmp     rdx, [rsp + 24]
    jg      .pop

    and     eax, 0xffffffff         ; index
    mov     rcx, [r12 + rax*8]
    mov     ecx, [rcx + 4]          ; processingTime
    mov     rdx, rcx
    shl     rdx, 32
    or      rdx, rax                ; key = (proc << 32) | index
    mov     rdi, rbx
    mov     esi, [rsp + 8]
    call    heap_push_i64
    mov     [rsp + 8], eax
    inc     dword [rsp]
    jmp     .push_loop

.pop:
    mov     rdi, rbx
    mov     esi, [rsp + 8]
    call    heap_pop_i64
    mov     [rsp + 8], edx
    mov     ecx, [rsp + 16]
    mov     [rbp + rcx*4], eax
    inc     dword [rsp + 16]
    shr     rax, 32                 ; processingTime
    add     [rsp + 24], rax
    jmp     .process

.done:
    mov     rax, rbp
    add     rsp, 32
    pop     r15
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

; int heap_push_i64(long *heap, int count, long value)  返回新大小
heap_push_i64:
    mov     eax, esi
    mov     [rdi + rax*8], rdx
.bubble:
    test    eax, eax
    jz      .done
    mov     ecx, eax
    dec     ecx
    shr     ecx, 1                  ; parent
    mov     r8, [rdi + rcx*8]
    cmp     r8, rdx
    jle     .done
    mov     [rdi + rax*8], r8
    mov     [rdi + rcx*8], rdx
    mov     eax, ecx
    jmp     .bubble
.done:
    lea     eax, [rsi + 1]
    ret

; long heap_pop_i64(long *heap, int count)  返回值在 rax，新大小在 edx
heap_pop_i64:
    mov     rax, [rdi]
    dec     esi
    jz      .done
    mov     r8, [rdi + rsi*8]
    mov     [rdi], r8
    xor     ecx, ecx
.loop:
    lea     r9d, [rcx*2 + 1]
    cmp     r9d, esi
    jge     .done
    lea     r10d, [r9 + 1]
    cmp     r10d, esi
    jge     .no_right
    mov     r11, [rdi + r9*8]
    mov     rdx, [rdi + r10*8]
    cmp     rdx, r11
    jge     .no_right
    mov     r9d, r10d
.no_right:
    mov     r11, [rdi + r9*8]
    cmp     r11, r8
    jge     .done
    mov     [rdi + rcx*8], r11
    mov     [rdi + r9*8], r8
    mov     ecx, r9d
    jmp     .loop
.done:
    mov     edx, esi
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

; void sift_down_i64(long *a, int start, int end)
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
