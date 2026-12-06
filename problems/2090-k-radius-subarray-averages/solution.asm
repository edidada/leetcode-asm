; LeetCode 2090. K Radius Subarray Averages
; int *getAverages(int *nums, int numsSize, int k, int *returnSize)
; 固定长度 2k+1 的窗口滑动求和；窗口不完整的下标置 -1。
; 窗口和用 64 位保存，除法向零截断。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize, edx = k, rcx = returnSize

default rel

section .bss
averages_buffer:
    resd 100005

section .text
global getAverages
getAverages:
    push    rbx
    push    rbp
    push    r12

    mov     ebx, esi                ; n
    mov     ebp, edx                ; k
    lea     r12, [rel averages_buffer]
    mov     dword [rcx], esi        ; *returnSize = n

    xor     ecx, ecx
.fill:
    cmp     ecx, ebx
    jge     .filled
    mov     dword [r12 + rcx*4], -1
    inc     ecx
    jmp     .fill
.filled:
    lea     r9, [rbp + rbp + 1]     ; window = 2k + 1
    cmp     rbx, r9
    jl      .done                   ; 窗口比数组还长

    ; 初始窗口 nums[0 .. 2k]
    xor     r11, r11                ; 64 位窗口和
    xor     ecx, ecx
.sum_first:
    cmp     ecx, ebp
    jg      .sum_second
    movsxd  rax, dword [rdi + rcx*4]
    add     r11, rax
    inc     ecx
    jmp     .sum_first
.sum_second:
    lea     ecx, [rbp + 1]
.sum_rest:
    cmp     rcx, r9
    jge     .sum_ready
    movsxd  rax, dword [rdi + rcx*4]
    add     r11, rax
    inc     ecx
    jmp     .sum_rest
.sum_ready:
    mov     r10, rbp                ; center i = k
.loop:
    lea     rax, [r10 + rbp]        ; i + k
    cmp     rax, rbx
    jge     .done
    mov     rax, r11
    cqo
    idiv    r9
    mov     dword [r12 + r10*4], eax

    ; 窗口右移：减去 nums[i-k]，加上 nums[i+k+1]
    mov     rdx, r10
    sub     rdx, rbp
    movsxd  rax, dword [rdi + rdx*4]
    sub     r11, rax
    lea     rdx, [r10 + rbp + 1]
    cmp     rdx, rbx
    jge     .no_add
    movsxd  rax, dword [rdi + rdx*4]
    add     r11, rax
.no_add:
    inc     r10
    jmp     .loop

.done:
    mov     rax, r12
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
