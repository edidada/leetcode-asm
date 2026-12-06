; LeetCode 1746. Maximum Subarray Sum After One Operation
; int maxSumAfterOperation(int *nums, int numsSize)
; 动态规划：
;   dp0 = 当前子数组还没使用平方操作的最大和；
;   dp1 = 当前子数组已经使用平方操作的最大和。
; 每个元素可以接在前一段后面，也可以从当前元素重新开始；
; dp1 还可以选择在当前位置使用平方操作。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize, 返回值 eax

default rel

section .text
global maxSumAfterOperation
maxSumAfterOperation:
    push    rbx

    mov     rax, 0xC000000000000000
    mov     r9, rax                 ; dp1 = -inf
    mov     r10, rax                ; 答案 = -inf
    xor     r8d, r8d                ; dp0 = 0
    xor     ecx, ecx
.loop:
    cmp     ecx, esi
    jge     .done
    movsxd  rax, dword [rdi + rcx*4]

    ; new0 = max(dp0 + x, x)
    lea     rdx, [r8 + rax]
    cmp     rdx, rax
    jge     .n0_done
    mov     rdx, rax
.n0_done:
    mov     r11, rdx                ; 保存 new0

    mov     rdx, rax
    imul    rdx, rax                ; x * x

    ; new1 = max(dp1 + x, dp0 + x*x, x*x)
    mov     rbx, r9
    add     rbx, rax
    cmp     rbx, rdx
    jge     .c1_done
    mov     rbx, rdx
.c1_done:
    add     rdx, r8
    cmp     rbx, rdx
    jge     .n1_done
    mov     rbx, rdx
.n1_done:
    mov     r9, rbx
    mov     r8, r11

    cmp     rbx, r10
    jle     .next
    mov     r10, rbx
.next:
    inc     ecx
    jmp     .loop

.done:
    mov     eax, r10d
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
