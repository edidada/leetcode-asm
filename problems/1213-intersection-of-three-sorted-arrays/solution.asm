; LeetCode 1213. Intersection of Three Sorted Arrays
; int *arraysIntersection(int *arr1, int arr1Size,
;                         int *arr2, int arr2Size,
;                         int *arr3, int arr3Size,
;                         int *returnSize)
; 三个指针分别扫描有序数组：相等时写入答案并同时前进，否则前进最小的那个。
;
; System V AMD64 ABI:
;   rdi = arr1, esi = arr1Size, rdx = arr2, ecx = arr2Size,
;   r8 = arr3, r9d = arr3Size, [rsp+8] = returnSize

default rel

section .bss
align 4
intersection_buffer:
    resd 1024

section .text
global arraysIntersection
arraysIntersection:
    mov     r10, qword [rsp + 8]    ; returnSize
    push    rbx
    push    r12
    lea     rbx, [rel intersection_buffer]
    xor     r12d, r12d              ; 输出长度

    ; 用结束指针代替下标，方便比较
    movsxd  rax, esi
    lea     rsi, [rdi + rax*4]      ; end1
    movsxd  rax, ecx
    lea     rcx, [rdx + rax*4]      ; end2
    movsxd  rax, r9d
    lea     r9, [r8 + rax*4]        ; end3

.loop:
    cmp     rdi, rsi
    jae     .done
    cmp     rdx, rcx
    jae     .done
    cmp     r8, r9
    jae     .done

    mov     eax, dword [rdi]
    mov     r11d, dword [rdx]
    cmp     eax, r11d
    jne     .v1_vs_v2

    cmp     eax, dword [r8]
    jne     .v1_vs_v3

    mov     dword [rbx + r12*4], eax
    inc     r12d
    add     rdi, 4
    add     rdx, 4
    add     r8, 4
    jmp     .loop

.v1_vs_v2:
    jl      .advance1
    add     rdx, 4
    jmp     .loop

.v1_vs_v3:
    jl      .advance1
    add     r8, 4
    jmp     .loop

.advance1:
    add     rdi, 4
    jmp     .loop

.done:
    mov     dword [r10], r12d
    mov     rax, rbx
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
