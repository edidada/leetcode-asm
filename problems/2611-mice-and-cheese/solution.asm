; LeetCode 2611. Mice and Cheese
; int miceAndCheese(int *reward1, int reward1Size,
;                   int *reward2, int reward2Size, int k)
; 先假设全部选 reward2，再把 k 个差值 reward1[i]-reward2[i] 最大的改成 reward1。
;
; System V AMD64 ABI: rdi = reward1, esi = reward1Size,
;                     rdx = reward2, ecx = reward2Size, r8d = k

default rel

section .bss
align 8
mc_diff: resd 100001

section .text
global miceAndCheese
miceAndCheese:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 8

    mov     r12, rdi                ; reward1
    mov     r13, rdx                ; reward2
    mov     r14d, esi               ; n
    mov     r15d, r8d               ; k

    lea     rbx, [rel mc_diff]
    xor     ebp, ebp                ; 答案（先累加 reward2）
    xor     ecx, ecx
.build:
    cmp     ecx, r14d
    jge     .sort
    mov     eax, dword [r12 + rcx*4]
    sub     eax, dword [r13 + rcx*4]
    mov     dword [rbx + rcx*4], eax
    movsxd  rax, dword [r13 + rcx*4]
    add     rbp, rax
    inc     ecx
    jmp     .build

.sort:
    mov     rdi, rbx
    mov     esi, r14d
    call    mc_heap_sort

    ; 加上最大的 k 个差值（排序后位于末尾）
    mov     eax, r14d
    sub     eax, r15d
    mov     ecx, eax
.add_top:
    cmp     ecx, r14d
    jge     .done
    movsxd  rax, dword [rbx + rcx*4]
    add     rbp, rax
    inc     ecx
    jmp     .add_top

.done:
    mov     rax, rbp
    add     rsp, 8
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

; void mc_heap_sort(int *a, int n) —— 升序堆排序
mc_heap_sort:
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
    call    mc_sift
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
    call    mc_sift
    dec     r13d
    jmp     .extract
.done:
    add     rsp, 8
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

; void mc_sift(int *a, int start, int end)，end 为开区间
mc_sift:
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
