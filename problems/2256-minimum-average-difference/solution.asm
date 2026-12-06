; LeetCode 2256. Minimum Average Difference
; int minimumAverageDifference(int *nums, int numsSize)
; 求前缀和，对每个下标 i 计算 左平均值 = prefix[i+1]/(i+1) 与
; 右平均值 = (total-prefix[i+1])/(n-i-1)（i 为最后一个时为 0），
; 取绝对差最小且下标最小的位置。所有和用 64 位。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize

default rel

section .text
global minimumAverageDifference
minimumAverageDifference:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14

    mov     ebx, esi                ; n
    xor     r8d, r8d                ; total
    xor     ecx, ecx
.sum:
    cmp     ecx, ebx
    jge     .sum_done
    movsxd  rax, dword [rdi + rcx*4]
    add     r8, rax
    inc     ecx
    jmp     .sum

.sum_done:
    mov     r10, -1                 ; 最小差
    xor     r11d, r11d              ; 最小差下标
    xor     r9d, r9d                ; 前缀和
    xor     ebp, ebp                ; i
.loop:
    cmp     ebp, ebx
    jge     .done
    movsxd  rax, dword [rdi + rbp*4]
    add     r9, rax

    ; left = prefix / (i + 1)
    mov     rax, r9
    xor     edx, edx
    lea     r12, [rbp + 1]
    div     r12
    mov     r13, rax                ; left

    ; right = (total - prefix) / (n - i - 1)，最后一个元素为 0
    mov     rax, r8
    sub     rax, r9
    mov     r12, rbx
    sub     r12, rbp
    dec     r12
    test    r12, r12
    jz      .right_zero
    xor     edx, edx
    div     r12
    mov     r14, rax
    jmp     .have_right
.right_zero:
    xor     r14d, r14d
.have_right:
    mov     rax, r13
    sub     rax, r14
    mov     rdx, rax
    neg     rdx
    cmp     rax, 0
    cmovl   rax, rdx
    cmp     rax, r10
    jae     .next
    mov     r10, rax
    mov     r11, rbp
.next:
    inc     ebp
    jmp     .loop

.done:
    mov     eax, r11d
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
