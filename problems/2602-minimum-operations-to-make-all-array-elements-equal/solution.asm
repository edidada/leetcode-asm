; LeetCode 2602. Minimum Operations to Make All Array Elements Equal
; long long *minOperations(int *nums, int numsSize, int *queries, int queriesSize)
; 排序 + 前缀和 + 每个查询二分。
; 对查询 q，设 idx 为第一个 >= q 的下标，则
;   cost = q*idx - pre[idx] + (pre[n] - pre[idx]) - (n - idx)*q
;
; System V AMD64 ABI: rdi = nums, esi = numsSize,
;                     rdx = queries, ecx = queriesSize，返回值 rax

default rel

section .bss
align 8
mo_arr: resd 100001
mo_pre: resq 100001
mo_res: resq 100001

section .text
global minOperations
minOperations:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 8

    mov     r12, rdi                ; nums
    mov     r13d, esi               ; n
    mov     r14, rdx                ; queries
    mov     r15d, ecx               ; queriesSize

    ; 复制到静态缓冲区后原地堆排序
    lea     rbx, [rel mo_arr]
    xor     eax, eax
.copy:
    cmp     eax, r13d
    jge     .sorted
    mov     edx, dword [r12 + rax*4]
    mov     dword [rbx + rax*4], edx
    inc     eax
    jmp     .copy

.sorted:
    mov     rdi, rbx
    mov     esi, r13d
    call    mo_heap_sort

    ; pre[0] = 0, pre[i+1] = pre[i] + arr[i]
    lea     rbp, [rel mo_pre]
    mov     qword [rbp], 0
    xor     eax, eax
.prefix:
    cmp     eax, r13d
    jge     .prefix_done
    movsxd  rcx, dword [rbx + rax*4]
    add     rcx, qword [rbp + rax*8]
    mov     qword [rbp + rax*8 + 8], rcx
    inc     eax
    jmp     .prefix

.prefix_done:
    xor     r10d, r10d              ; 查询下标
.query_loop:
    cmp     r10d, r15d
    jge     .done
    movsxd  r8, dword [r14 + r10*4] ; q

    ; lower_bound：第一个 arr[idx] >= q
    xor     eax, eax                ; lo
    mov     r11d, r13d              ; hi
.bs:
    cmp     eax, r11d
    jge     .bs_done
    lea     ecx, [rax + r11]
    sar     ecx, 1
    movsxd  rdx, dword [rbx + rcx*4]
    cmp     rdx, r8
    jl      .bs_right
    mov     r11d, ecx
    jmp     .bs
.bs_right:
    lea     eax, [rcx + 1]
    jmp     .bs

.bs_done:
    movsxd  rcx, eax                ; idx
    mov     rax, r8
    imul    rax, rcx                ; q * idx
    sub     rax, qword [rbp + rcx*8]
    mov     rdx, qword [rbp + r13*8]
    sub     rdx, qword [rbp + rcx*8]
    add     rax, rdx                ; 右侧：sum - idx*q
    mov     rdx, r13
    sub     rdx, rcx
    imul    rdx, r8
    sub     rax, rdx
    lea     rdx, [rel mo_res]
    mov     qword [rdx + r10*8], rax
    inc     r10d
    jmp     .query_loop

.done:
    lea     rax, [rel mo_res]
    add     rsp, 8
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

; void mo_heap_sort(int *a, int n) —— 升序堆排序
mo_heap_sort:
    push    rbx
    push    r12
    push    r13
    push    r14
    sub     rsp, 8
    mov     rbx, rdi
    mov     r12d, esi

    mov     ecx, r12d
    shr     ecx, 1
    dec     ecx
.build:
    cmp     ecx, 0
    jl      .build_done
    mov     r14d, ecx
    mov     rdi, rbx
    mov     esi, ecx
    mov     edx, r12d
    call    mo_sift
    mov     ecx, r14d
    dec     ecx
    jmp     .build
.build_done:
    mov     r13d, r12d
    dec     r13d
.extract:
    cmp     r13d, 0
    jle     .done
    mov     eax, dword [rbx]
    mov     ecx, dword [rbx + r13*4]
    mov     dword [rbx], ecx
    mov     dword [rbx + r13*4], eax
    mov     rdi, rbx
    xor     esi, esi
    mov     edx, r13d
    call    mo_sift
    dec     r13d
    jmp     .extract
.done:
    add     rsp, 8
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

; void mo_sift(int *a, int start, int end)，end 为开区间
mo_sift:
    mov     eax, esi
    mov     r8d, dword [rdi + rax*4]
.loop:
    lea     ecx, [rax*2 + 1]
    cmp     ecx, edx
    jge     .place
    lea     r9d, [rcx + 1]
    cmp     r9d, edx
    jge     .no_right
    mov     r10d, dword [rdi + rcx*4]
    mov     r11d, dword [rdi + r9*4]
    cmp     r11d, r10d
    jle     .no_right
    mov     ecx, r9d
.no_right:
    mov     r9d, dword [rdi + rcx*4]
    cmp     r8d, r9d
    jge     .place
    mov     dword [rdi + rax*4], r9d
    mov     eax, ecx
    jmp     .loop
.place:
    mov     dword [rdi + rax*4], r8d
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
