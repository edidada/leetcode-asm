; LeetCode 3833. Count Dominant Indices
; int dominantIndices(int *nums, int numsSize)
; 从右往左维护后缀和与后缀个数，i 处支配当且仅当 nums[i] > 后缀平均，
; 等价于 nums[i] * 后缀个数 > 后缀和（避免浮点）。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize

default rel

section .text
global dominantIndices
dominantIndices:
    mov     ecx, esi                ; n
    cmp     ecx, 1
    jle     .zero
    movsxd  rax, ecx
    dec     rax
    movsxd  r8, dword [rdi + rax*4] ; 后缀和
    mov     r9d, 1                  ; 后缀个数
    xor     r10d, r10d              ; 答案
    dec     rax
.loop:
    test    rax, rax
    js      .done
    movsxd  r11, dword [rdi + rax*4]        ; nums[i]
    mov     rdx, r11
    movsxd  rsi, r9d
    imul    rdx, rsi                ; nums[i] * cnt
    cmp     rdx, r8
    jle     .next
    inc     r10d
.next:
    add     r8, r11
    inc     r9d
    dec     rax
    jmp     .loop
.done:
    mov     eax, r10d
    ret
.zero:
    xor     eax, eax
    ret

section .note.GNU-stack noalloc noexec nowrite progbits