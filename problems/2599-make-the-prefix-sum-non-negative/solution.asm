; LeetCode 2599. Make the Prefix Sum Non-negative
; int makePrefSumNonNegative(int *nums, int numsSize)
; 从左到右累加前缀和，同时把负数放入最小堆；前缀和为负时，把最小的负数移到末尾。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize

default rel

section .bss
align 8
ps_heap: resq 100005

section .text
global makePrefSumNonNegative
makePrefSumNonNegative:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    mov     r12, rdi
    mov     r13d, esi
    lea     r14, [rel ps_heap]
    xor     r8, r8                  ; prefix sum (64-bit)
    xor     r9d, r9d                ; heap size
    xor     r10d, r10d              ; operations
    xor     r11d, r11d              ; index

.loop:
    cmp     r11d, r13d
    jge     .done
    movsxd  rax, dword [r12 + r11*4]
    add     r8, rax
    test    rax, rax
    jns     .after_push

    ; 把负数压入最小堆
    mov     ecx, r9d
    mov     qword [r14 + rcx*8], rax
    inc     r9d
.sift_up:
    test    ecx, ecx
    jz      .up_done
    mov     edx, ecx
    dec     edx
    shr     edx, 1
    mov     rbx, qword [r14 + rdx*8]
    cmp     rbx, rax
    jle     .up_done
    mov     qword [r14 + rcx*8], rbx
    mov     ecx, edx
    jmp     .sift_up
.up_done:
    mov     qword [r14 + rcx*8], rax

.after_push:
    test    r8, r8
    jns     .next
    cmp     r9d, 0
    je      .next

    ; 弹出堆顶（最小的负数）
    mov     rax, qword [r14]
    mov     edx, r9d
    dec     edx
    mov     rcx, qword [r14 + rdx*8]
    dec     r9d
    test    r9d, r9d
    jz      .popped

    xor     ebx, ebx                ; pos = 0
.sift_down:
    lea     edx, [rbx*2 + 1]        ; left child
    cmp     edx, r9d
    jge     .place_last
    mov     rsi, qword [r14 + rdx*8]
    lea     ebp, [rdx + 1]          ; right child index
    cmp     ebp, r9d
    jge     .child_ready
    mov     rdi, qword [r14 + rbp*8]
    cmp     rdi, rsi
    jge     .child_ready
    mov     rsi, rdi
    mov     edx, ebp
.child_ready:
    cmp     rsi, rcx
    jge     .place_last
    mov     qword [r14 + rbx*8], rsi
    mov     ebx, edx
    jmp     .sift_down
.place_last:
    mov     qword [r14 + rbx*8], rcx
.popped:
    sub     r8, rax
    inc     r10d
    jmp     .after_push

.next:
    inc     r11d
    jmp     .loop

.done:
    mov     eax, r10d
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
