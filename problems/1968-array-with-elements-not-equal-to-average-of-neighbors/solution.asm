; LeetCode 1968. Array With Elements Not Equal to Average of Neighbors
; int *rearrangeArray(int *nums, int numsSize, int *returnSize)
; 先升序排序，再把排序结果交错排列：偶数下标放较小的一半，奇数下标放
; 较大的一半，这样任意相邻三个元素都不会构成等差关系。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize, rdx = returnSize

default rel

section .bss
sorted_buf:  resd 100000
rearr_res:   resd 100000

section .text
global rearrangeArray
rearrangeArray:
    push    rbx
    push    r12
    push    r13
    push    r14

    mov     dword [rdx], esi        ; *returnSize = n
    mov     r12d, esi               ; n
    lea     rbx, [sorted_buf]
    lea     r13, [rearr_res]

    ; 复制到静态缓冲区
    xor     ecx, ecx
.copy:
    cmp     ecx, r12d
    jge     .sort
    mov     eax, dword [rdi + rcx*4]
    mov     dword [rbx + rcx*4], eax
    inc     ecx
    jmp     .copy

.sort:
    cmp     r12d, 2
    jl      .fill
    mov     r14d, r12d
    shr     r14d, 1
    dec     r14d
.build:
    cmp     r14d, 0
    jl      .extract_setup
    mov     rdi, rbx
    mov     esi, r14d
    mov     edx, r12d
    call    sift_down
    dec     r14d
    jmp     .build
.extract_setup:
    mov     r14d, r12d
    dec     r14d
.extract:
    mov     eax, dword [rbx]
    mov     ecx, dword [rbx + r14*4]
    mov     dword [rbx], ecx
    mov     dword [rbx + r14*4], eax
    mov     rdi, rbx
    xor     esi, esi
    mov     edx, r14d
    call    sift_down
    dec     r14d
    jnz     .extract

.fill:
    mov     eax, r12d
    inc     eax
    shr     eax, 1                  ; mid = (n + 1) / 2
    xor     ecx, ecx
.fill_loop:
    cmp     ecx, r12d
    jge     .done
    mov     edx, ecx
    shr     edx, 1                  ; k = i / 2
    test    ecx, 1
    jnz     .odd
    mov     r8d, dword [rbx + rdx*4]
    jmp     .store
.odd:
    add     edx, eax
    mov     r8d, dword [rbx + rdx*4]
.store:
    mov     dword [r13 + rcx*4], r8d
    inc     ecx
    jmp     .fill_loop

.done:
    mov     rax, r13
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

; void sift_down(int *a, int start, int end)
; 升序堆排序使用的大顶堆，end 为开区间
sift_down:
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
