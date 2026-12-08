; LeetCode 3599. Partition Array to Minimize XOR
; int minXor(int *nums, int numsSize)
; 题目接口只传入数组，因此实现为“可分成任意多段（至少一段）”，
; 使各段 XOR 的最大值最小。
;
; dp[i] = 前 i 个元素划分后，各段 XOR 最大值的最小值
; dp[i] = min_{j < i} max(dp[j], xor(nums[j..i-1]))
;
; System V AMD64 ABI: rdi = nums, esi = numsSize

default rel

section .bss
align 8
px:     resd 260
dp:     resq 260

section .text
global minXor
minXor:
    lea     r8, [rel px]
    mov     dword [r8], 0
    xor     ecx, ecx
    xor     eax, eax

    ; 前缀 XOR
.px_loop:
    cmp     ecx, esi
    jge     .dp_start
    xor     eax, [rdi + rcx*4]
    inc     ecx
    mov     [r8 + rcx*4], eax
    jmp     .px_loop

.dp_start:
    lea     r9, [rel dp]
    mov     qword [r9], 0
    mov     ecx, 1

.outer:
    cmp     ecx, esi
    jg      .done
    mov     rax, 0x7fffffffffffffff
    xor     edx, edx

.inner:
    cmp     edx, ecx
    jge     .set
    mov     r10d, [r8 + rcx*4]
    xor     r10d, [r8 + rdx*4]
    movsxd  r10, r10d
    mov     r11, [r9 + rdx*8]
    cmp     r10, r11
    jle     .have_max
    mov     r11, r10
.have_max:
    cmp     r11, rax
    jge     .next
    mov     rax, r11
.next:
    inc     edx
    jmp     .inner

.set:
    mov     [r9 + rcx*8], rax
    inc     ecx
    jmp     .outer

.done:
    movsxd  rcx, esi
    mov     eax, [r9 + rcx*8]
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
