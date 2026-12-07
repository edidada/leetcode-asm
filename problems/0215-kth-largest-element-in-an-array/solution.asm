; LeetCode 215. Kth Largest Element in an Array
; int findKthLargest(int *nums, int numsSize, int k)
; 静态缓冲区 + 堆排序。
;
; System V AMD64 ABI: rdi = nums, esi = n, edx = k

default rel

section .bss
align 16
kl_arr:
    resd 100001

section .text
global findKthLargest
findKthLargest:
    push    rbx
    push    rbp
    push    r12
    mov     rbx, rdi
    mov     r12d, edx
    mov     ebp, esi
    lea     rdi, [rel kl_arr]
    xor     ecx, ecx
.copy:
    cmp     ecx, esi
    jge     .sorted
    mov     eax, dword [rbx + rcx * 4]
    mov     dword [rdi + rcx * 4], eax
    inc     ecx
    jmp     .copy
.sorted:
    mov     esi, ebp
    call    heap_sort
    mov     eax, ebp
    sub     eax, r12d
    lea     rdx, [rel kl_arr]
    mov     eax, dword [rdx + rax * 4]
    pop     r12
    pop     rbp
    pop     rbx
    ret

heap_sort:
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
    call    sift_down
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
    mov     ecx, dword [rbx + r13 * 4]
    mov     dword [rbx], ecx
    mov     dword [rbx + r13 * 4], eax
    mov     rdi, rbx
    xor     esi, esi
    mov     edx, r13d
    call    sift_down
    dec     r13d
    jmp     .extract
.done:
    add     rsp, 8
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

sift_down:
    mov     eax, esi
.loop:
    mov     ecx, eax
    shl     ecx, 1
    inc     ecx
    cmp     ecx, edx
    jge     .done
    mov     r8d, ecx
    inc     r8d
    cmp     r8d, edx
    jge     .have
    mov     r9d, dword [rdi + rcx * 4]
    mov     r10d, dword [rdi + r8 * 4]
    cmp     r10d, r9d
    jle     .have
    mov     ecx, r8d
.have:
    mov     r9d, dword [rdi + rcx * 4]
    mov     r10d, dword [rdi + rax * 4]
    cmp     r10d, r9d
    jge     .done
    mov     dword [rdi + rax * 4], r9d
    mov     dword [rdi + rcx * 4], r10d
    mov     eax, ecx
    jmp     .loop
.done:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
