; LeetCode 3478. Choose K Elements With Maximum Sum
; long long *findMaxSum(int *nums1, int nums1Size, int *nums2,
;                       int nums2Size, int k, int *returnSize)
; Sort indices by nums1.  While sweeping groups of equal nums1, keep the
; k largest nums2 values of all strictly smaller indices in a min-heap.
;
; System V AMD64 ABI: rdi = nums1, esi = n, rdx = nums2, ecx = n2,
;                      r8d = k, r9 = returnSize

default rel

section .bss
align 8
kf_idx:
    resq 100005
kf_ans:
    resq 100005
kf_heap:
    resd 100005
kf_size:
    resd 1
kf_ret:
    resq 1

section .text
global findMaxSum
findMaxSum:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15

    mov     r12, rdi                ; nums1
    mov     r13, rdx                ; nums2
    mov     r14d, esi               ; n
    mov     r15d, r8d               ; k
    mov     qword [rel kf_ret], r9
    mov     dword [rel kf_size], 0

    lea     rdi, [rel kf_idx]
    xor     ecx, ecx
.fill_idx:
    cmp     ecx, r14d
    jge     .idx_done
    mov     qword [rdi + rcx*8], rcx
    inc     ecx
    jmp     .fill_idx
.idx_done:
    mov     rdi, r12
    lea     rsi, [rel kf_idx]
    mov     edx, r14d
    call    sort_by_nums1

    xor     ebx, ebx                ; group start
    xor     ebp, ebp                ; sum of top k
.group_loop:
    cmp     ebx, r14d
    jge     .groups_done

    lea     r10, [rel kf_idx]
    mov     rax, qword [r10 + rbx*8]
    mov     edx, dword [r12 + rax*4] ; current nums1 value
    mov     r9d, ebx                 ; group end
.find_end:
    cmp     r9d, r14d
    jge     .end_found
    mov     rax, qword [r10 + r9*8]
    cmp     dword [r12 + rax*4], edx
    jne     .end_found
    inc     r9d
    jmp     .find_end
.end_found:

    ; answer for this group is the sum from strictly smaller values
    lea     r11, [rel kf_ans]
    mov     r8d, ebx
.ans_loop:
    cmp     r8d, r9d
    jge     .ans_done
    mov     rax, qword [r10 + r8*8]
    mov     qword [r11 + rax*8], rbp
    inc     r8d
    jmp     .ans_loop
.ans_done:

    ; insert this group's nums2 values
    mov     r8d, ebx
.insert_loop:
    cmp     r8d, r9d
    jge     .insert_done
    mov     rax, qword [r10 + r8*8]
    mov     edi, dword [r13 + rax*4]
    movsxd  rax, edi
    add     rbp, rax
    call    heap_push

    mov     eax, dword [rel kf_size]
    cmp     eax, r15d
    jle     .no_pop
    lea     rax, [rel kf_heap]
    mov     r11d, dword [rax]           ; 被移除的最小值
    call    heap_pop_min
    movsxd  rdx, r11d
    sub     rbp, rdx
.no_pop:
    inc     r8d
    jmp     .insert_loop
.insert_done:

    mov     ebx, r9d
    jmp     .group_loop
.groups_done:

    mov     rcx, qword [rel kf_ret]
    mov     dword [rcx], r14d
    lea     rax, [rel kf_ans]
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

; ascending sort of indices by nums1
; rdi = nums1, rsi = index array, edx = n
sort_by_nums1:
    push    rbx
    mov     ebx, edx
    cmp     ebx, 2
    jl      .sort_done
    mov     r8d, ebx
    shr     r8d, 1
    dec     r8d
.build:
    cmp     r8d, 0
    jl      .extract_init
    mov     edx, r8d
    lea     ecx, [rbx - 1]
    call    sift_idx
    dec     r8d
    jmp     .build
.extract_init:
    dec     ebx
.extract:
    cmp     ebx, 0
    jle     .sort_done
    mov     rax, qword [rsi]
    mov     rcx, qword [rsi + rbx*8]
    mov     qword [rsi], rcx
    mov     qword [rsi + rbx*8], rax
    xor     edx, edx
    mov     ecx, ebx
    dec     ecx
    call    sift_idx
    dec     ebx
    jmp     .extract
.sort_done:
    pop     rbx
    ret

; rdi = nums1, rsi = index array, edx = root, ecx = end (inclusive)
sift_idx:
    push    r8
    push    r9
    push    r10
    push    r11
    mov     r8, rdx
.sift_loop:
    lea     r9, [r8*2 + 1]
    cmp     r9, rcx
    jg      .sift_done
    mov     r10, r9
    lea     r11, [r9 + 1]
    cmp     r11, rcx
    jg      .child_chosen
    mov     rax, qword [rsi + r9*8]
    mov     eax, dword [rdi + rax*4]
    mov     rdx, qword [rsi + r11*8]
    mov     edx, dword [rdi + rdx*4]
    cmp     edx, eax
    jle     .child_chosen
    mov     r10, r11
.child_chosen:
    mov     rax, qword [rsi + r8*8]
    mov     eax, dword [rdi + rax*4]
    mov     rdx, qword [rsi + r10*8]
    mov     edx, dword [rdi + rdx*4]
    cmp     eax, edx
    jge     .sift_done
    mov     rax, qword [rsi + r8*8]
    mov     rdx, qword [rsi + r10*8]
    mov     qword [rsi + r8*8], rdx
    mov     qword [rsi + r10*8], rax
    mov     r8, r10
    jmp     .sift_loop
.sift_done:
    pop     r11
    pop     r10
    pop     r9
    pop     r8
    ret

; min-heap push, value in edi
heap_push:
    push    r8
    push    r9
    push    r10
    push    r11
    mov     eax, dword [rel kf_size]
    lea     r9, [rel kf_heap]
    mov     dword [r9 + rax*4], edi
    inc     eax
    mov     dword [rel kf_size], eax
    dec     eax
.loop:
    test    eax, eax
    jz      .done
    mov     ecx, eax
    dec     ecx
    shr     ecx, 1
    mov     edx, dword [r9 + rcx*4]
    cmp     edx, dword [r9 + rax*4]
    jle     .done
    mov     r8d, dword [r9 + rax*4]
    mov     dword [r9 + rax*4], edx
    mov     dword [r9 + rcx*4], r8d
    mov     eax, ecx
    jmp     .loop
.done:
    pop     r11
    pop     r10
    pop     r9
    pop     r8
    ret

; remove the minimum from the min-heap
heap_pop_min:
    push    r8
    push    r9
    push    r10
    push    r11
    mov     eax, dword [rel kf_size]
    dec     eax
    mov     dword [rel kf_size], eax
    lea     r9, [rel kf_heap]
    test    eax, eax
    jz      .done
    mov     edx, dword [r9 + rax*4]
    mov     dword [r9], edx
    xor     eax, eax
.loop:
    lea     ecx, [rax*2 + 1]
    cmp     ecx, dword [rel kf_size]
    jge     .done
    lea     r8d, [ecx + 1]
    cmp     r8d, dword [rel kf_size]
    jge     .child
    mov     edx, dword [r9 + rcx*4]
    cmp     dword [r9 + r8*4], edx
    jge     .child
    mov     ecx, r8d
.child:
    mov     edx, dword [r9 + rax*4]
    mov     r8d, dword [r9 + rcx*4]
    cmp     edx, r8d
    jle     .done
    mov     dword [r9 + rax*4], r8d
    mov     dword [r9 + rcx*4], edx
    mov     eax, ecx
    jmp     .loop
.done:
    pop     r11
    pop     r10
    pop     r9
    pop     r8
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
