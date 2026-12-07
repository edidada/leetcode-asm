; LeetCode 2554. Maximum Number of Integers to Choose From a Range I
; int maxCount(int *banned, int bannedSize, int n, int maxSum)
; 用布尔数组标记 [1, n] 中被禁止的数，然后从 1 到 n 贪心选取：
; 只要加入后总和不超过 maxSum 就选，否则停止。
;
; System V AMD64 ABI: rdi = banned, esi = bannedSize, edx = n,
;                      ecx = maxSum, 返回值 eax

default rel

section .bss
align 1
bc_ban:
    resb 10005

section .text
global maxCount
maxCount:
    mov     edx, edx                ; n 零扩展
    lea     r8, [rel bc_ban]
    xor     eax, eax
    lea     r9d, [rdx + 1]
.zero:
    cmp     eax, r9d
    jge     .zero_done
    mov     byte [r8 + rax], 0
    inc     eax
    jmp     .zero
.zero_done:
    xor     eax, eax
.mark:
    cmp     eax, esi
    jge     .mark_done
    mov     r9d, dword [rdi + rax*4]
    cmp     r9d, 1
    jl      .mark_next
    cmp     r9d, edx
    jg      .mark_next
    mov     byte [r8 + r9], 1
.mark_next:
    inc     eax
    jmp     .mark
.mark_done:
    xor     r10d, r10d              ; 当前总和
    xor     r11d, r11d              ; 选取个数
    mov     eax, 1
.pick:
    cmp     eax, edx
    jg      .pick_done
    cmp     byte [r8 + rax], 0
    jne     .pick_next
    mov     r9d, r10d
    add     r9d, eax
    cmp     r9d, ecx
    jg      .pick_done
    mov     r10d, r9d
    inc     r11d
.pick_next:
    inc     eax
    jmp     .pick
.pick_done:
    mov     eax, r11d
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
