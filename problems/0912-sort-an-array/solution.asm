; LeetCode 912. Sort an Array
; int *sortArray(int *nums, int numsSize, int *returnSize)
; 原地堆排序（升序），O(n log n) 时间、O(1) 额外空间。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize, rdx = returnSize

default rel

section .text
global sortArray
sortArray:
    mov     dword [rdx], esi
    mov     rax, rdi
    cmp     esi, 2
    jl      .done

    push    rbx
    push    r12
    push    r13
    mov     rbx, rdi                ; nums
    mov     r12d, esi               ; n

    ; 建堆：i = n / 2 - 1 .. 0
    mov     r13d, esi
    shr     r13d, 1
    dec     r13d

.build_heap:
    mov     rdi, rbx
    mov     esi, r13d
    mov     edx, r12d
    call    sift_down
    dec     r13d
    jns     .build_heap

    ; 依次把堆顶换到末尾，并缩小堆
    mov     r13d, r12d
    dec     r13d                    ; end = n - 1

.extract:
    mov     eax, dword [rbx]
    mov     ecx, dword [rbx + r13*4]
    mov     dword [rbx], ecx
    mov     dword [rbx + r13*4], eax

    mov     rdi, rbx
    xor     esi, esi
    mov     edx, r13d
    call    sift_down

    dec     r13d
    jnz     .extract

    mov     rax, rbx
    pop     r13
    pop     r12
    pop     rbx
    ret

.done:
    ret

; void sift_down(int *a, int start, int end)
; end 为开区间；rdi = a, esi = start, edx = end
sift_down:
    mov     eax, esi                ; root
    mov     r8d, dword [rdi + rax*4] ; root value

.loop:
    lea     ecx, [rax*2 + 1]        ; left child
    cmp     ecx, edx
    jge     .place

    lea     r9d, [rcx + 1]          ; right child
    cmp     r9d, edx
    jge     .no_right
    mov     r10d, dword [rdi + rcx*4]
    mov     r11d, dword [rdi + r9*4]
    cmp     r11d, r10d
    jle     .no_right
    mov     ecx, r9d                ; child = larger child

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
