; LeetCode 1802. Maximum Value at a Given Index in a Bounded Array
; int maxValue(int n, int index, int maxSum)
; 二分答案 v，检查以 v 为峰值时能构造出的最小总和是否不超过 maxSum。
; 单侧 len 个元素的最小和为 v-1, v-2, ... 并截断到 1。
;
; System V AMD64 ABI: edi = n, esi = index, edx = maxSum

default rel

section .text
global maxValue
maxValue:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    mov     r12d, edi               ; n
    mov     r13d, esi               ; index
    mov     r14d, edx               ; maxSum
    mov     ebx, 1                  ; lo = 1
    mov     r15d, edx               ; hi = maxSum

.loop:
    cmp     ebx, r15d
    jge     .done
    lea     eax, [rbx + r15]
    inc     eax
    shr     eax, 1                  ; mid = (lo + hi + 1) / 2
    mov     ebp, eax

    mov     edi, r13d               ; 左侧长度
    mov     esi, ebp
    call    sum_side
    mov     r10, rax

    mov     edi, r12d
    sub     edi, r13d
    dec     edi                     ; 右侧长度 = n - index - 1
    mov     esi, ebp
    call    sum_side

    add     rax, r10
    mov     edx, ebp
    add     rax, rdx                ; 总和 = 左 + 峰值 + 右
    cmp     rax, r14
    jle     .feasible
    lea     r15d, [rbp - 1]
    jmp     .loop

.feasible:
    mov     ebx, ebp
    jmp     .loop

.done:
    mov     eax, ebx
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

; long sum_side(int len, int peak)
; 峰值两侧某一侧 len 个元素的最小总和（元素 >= 1）。
; edi = len, esi = peak, 返回值 rax
sum_side:
    mov     r8d, esi
    dec     r8d                     ; k = peak - 1，相邻元素最大可取 k
    cmp     edi, r8d
    jg      .short
    ; len <= k: 求和 (peak-len) .. (peak-1)
    lea     eax, [rsi + rsi]
    sub     eax, edi
    dec     eax                     ; 2*peak - len - 1
    mov     ecx, edi
    imul    rax, rcx
    shr     rax, 1
    ret

.short:
    ; len > k: k 项递减到 1，其余全是 1
    mov     eax, esi
    dec     eax
    imul    rax, rsi                ; (peak-1) * peak
    shr     rax, 1
    mov     ecx, edi
    sub     ecx, esi
    inc     ecx                     ; len - peak + 1
    add     rax, rcx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
