; LeetCode 2779. Maximum Beauty of an Array After Applying Operation
; int maximumBeauty(int *nums, int numsSize, int k)
; 每个元素可以变成 [x-k, x+k] 内任意整数，因此选出的一组成员在排序后
; 满足最大值 - 最小值 <= 2k 即可。排序后滑动窗口求最长区间。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize, edx = k, 返回值 eax

default rel

section .text
global maximumBeauty
maximumBeauty:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15
    mov     rbx, rdi                ; nums
    mov     r12d, esi               ; n
    mov     r13d, edx
    add     r13d, r13d              ; 2k

    cmp     r12d, 2
    jl      .window

    ; 堆排序
    mov     r14d, r12d
    shr     r14d, 1
    dec     r14d
.build:
    mov     rdi, rbx
    mov     esi, r14d
    mov     edx, r12d
    call    msift
    dec     r14d
    jns     .build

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
    call    msift
    dec     r14d
    jnz     .extract

.window:
    xor     r8d, r8d                ; left
    xor     r9d, r9d                ; right
    xor     r10d, r10d              ; best
.loop:
    cmp     r9d, r12d
    jge     .done
    mov     eax, dword [rbx + r9*4]
    sub     eax, dword [rbx + r8*4]
    cmp     eax, r13d
    jle     .count
    inc     r8d
    jmp     .loop
.count:
    mov     eax, r9d
    sub     eax, r8d
    inc     eax
    cmp     eax, r10d
    jle     .next
    mov     r10d, eax
.next:
    inc     r9d
    jmp     .loop

.done:
    mov     eax, r10d
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

; void msift(int *a, int root, int end)，end 为开区间。
msift:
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
