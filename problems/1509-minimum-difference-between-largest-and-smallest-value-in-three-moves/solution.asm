; LeetCode 1509. Minimum Difference Between Largest and Smallest Value in
;              Three Moves
; int minDifference(int *nums, int numsSize)
; 三次操作等价于从两端共删除 3 个元素。排序后，答案只可能是以下四种：
;   nums[n-4] - nums[0]    删除最大的 3 个
;   nums[n-3] - nums[1]
;   nums[n-2] - nums[2]
;   nums[n-1] - nums[3]
; 这里不整体排序，只线性维护最小的 4 个和最大的 4 个元素。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize, 返回值 eax

default rel

section .text
global minDifference
minDifference:
    push    rbx
    cmp     esi, 4
    jle     .zero
    sub     rsp, 40                 ; rsp: 最小 4 个, rsp+16: 最大 4 个

    mov     eax, 0x7fffffff
    mov     dword [rsp], eax
    mov     dword [rsp + 4], eax
    mov     dword [rsp + 8], eax
    mov     dword [rsp + 12], eax
    mov     eax, 0x80000000
    mov     dword [rsp + 16], eax
    mov     dword [rsp + 20], eax
    mov     dword [rsp + 24], eax
    mov     dword [rsp + 28], eax

    xor     r8d, r8d
.outer:
    cmp     r8d, esi
    jge     .compute
    mov     edx, dword [rdi + r8*4]

    ; ---- 维护最小的 4 个元素（升序）----
    mov     eax, dword [rsp + 12]
    cmp     edx, eax
    jge     .s_done

    mov     ecx, 2
.s_find:
    cmp     ecx, 0
    jl      .s_insert0
    cmp     dword [rsp + rcx*4], edx
    jle     .s_found
    dec     ecx
    jmp     .s_find

.s_insert0:
    mov     eax, dword [rsp + 8]
    mov     dword [rsp + 12], eax
    mov     eax, dword [rsp + 4]
    mov     dword [rsp + 8], eax
    mov     eax, dword [rsp]
    mov     dword [rsp + 4], eax
    mov     dword [rsp], edx
    jmp     .s_done

.s_found:
    mov     eax, 3
.s_shift:
    cmp     eax, ecx
    jle     .s_place
    mov     r9d, dword [rsp + rax*4 - 4]
    mov     dword [rsp + rax*4], r9d
    dec     eax
    jmp     .s_shift
.s_place:
    lea     eax, [rcx + 1]
    mov     dword [rsp + rax*4], edx
.s_done:

    ; ---- 维护最大的 4 个元素（升序）----
    mov     eax, dword [rsp + 16]
    cmp     edx, eax
    jle     .l_done

    mov     ecx, 1
.l_find:
    cmp     ecx, 3
    jg      .l_append
    cmp     dword [rsp + 16 + rcx*4], edx
    jg      .l_found
    inc     ecx
    jmp     .l_find

.l_append:
    mov     eax, dword [rsp + 20]
    mov     dword [rsp + 16], eax
    mov     eax, dword [rsp + 24]
    mov     dword [rsp + 20], eax
    mov     eax, dword [rsp + 28]
    mov     dword [rsp + 24], eax
    mov     dword [rsp + 28], edx
    jmp     .l_done

.l_found:
    xor     eax, eax
.l_shift:
    cmp     eax, ecx
    jge     .l_place
    mov     r9d, dword [rsp + 20 + rax*4]
    mov     dword [rsp + 16 + rax*4], r9d
    inc     eax
    jmp     .l_shift
.l_place:
    lea     eax, [rcx - 1]
    mov     dword [rsp + 16 + rax*4], edx
.l_done:

    inc     r8d
    jmp     .outer

.compute:
    mov     ebx, 0x7fffffff
    xor     ecx, ecx
.cmp_loop:
    cmp     ecx, 4
    jge     .done
    mov     eax, dword [rsp + 16 + rcx*4]
    sub     eax, dword [rsp + rcx*4]
    cmp     eax, ebx
    jge     .cmp_next
    mov     ebx, eax
.cmp_next:
    inc     ecx
    jmp     .cmp_loop

.done:
    mov     eax, ebx
    add     rsp, 40
    pop     rbx
    ret

.zero:
    xor     eax, eax
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
