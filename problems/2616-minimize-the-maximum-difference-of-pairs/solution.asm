; LeetCode 2616. Minimize the Maximum Difference of Pairs
; int minimizeMax(int *nums, int numsSize, int p)
; 排序后二分答案 d，贪心检查能否选出 p 对相邻元素使差 <= d。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize, edx = p

default rel

section .bss
align 8
md_arr: resd 100001

section .text
global minimizeMax
minimizeMax:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 8

    mov     r12, rdi                ; nums
    mov     r13d, esi               ; n
    mov     r14d, edx               ; p

    lea     rbx, [rel md_arr]
    xor     eax, eax
.copy:
    cmp     eax, r13d
    jge     .sorted
    mov     ecx, dword [r12 + rax*4]
    mov     dword [rbx + rax*4], ecx
    inc     eax
    jmp     .copy

.sorted:
    mov     rdi, rbx
    mov     esi, r13d
    call    md_heap_sort

    test    r14d, r14d
    jz      .zero

    xor     r15d, r15d              ; lo = 0
    movsxd  rbp, dword [rbx + r13*4 - 4]
    movsxd  rax, dword [rbx]
    sub     rbp, rax                ; hi = max - min

.bs:
    cmp     r15d, ebp
    jge     .result
    lea     r10d, [r15 + rbp]
    sar     r10d, 1                 ; mid

    ; 贪心计数
    xor     eax, eax                ; i
    xor     ecx, ecx                ; pairs
.pair:
    mov     edx, r13d
    dec     edx
    cmp     eax, edx
    jge     .pair_done
    movsxd  rdx, dword [rbx + rax*4 + 4]
    movsxd  r11, dword [rbx + rax*4]
    sub     rdx, r11
    cmp     rdx, r10
    jg      .skip
    inc     ecx
    add     eax, 2
    jmp     .pair
.skip:
    inc     eax
    jmp     .pair

.pair_done:
    cmp     ecx, r14d
    jge     .feasible
    lea     r15d, [r10 + 1]         ; lo = mid + 1
    jmp     .bs
.feasible:
    mov     ebp, r10d               ; hi = mid
    jmp     .bs

.result:
    mov     eax, r15d
    jmp     .ret
.zero:
    xor     eax, eax
.ret:
    add     rsp, 8
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

; void md_heap_sort(int *a, int n) —— 升序堆排序
md_heap_sort:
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
    call    md_sift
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
    call    md_sift
    dec     r13d
    jmp     .extract
.done:
    add     rsp, 8
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

; void md_sift(int *a, int start, int end)
md_sift:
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
