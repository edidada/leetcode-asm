; LeetCode 1674. Minimum Moves to Make Array Complementary
; int minMoves(int *nums, int numsSize, int limit)
; 首尾配对，每对 (a, b) 的目标和 s：
;   s == a+b        -> 0 次
;   a+1 <= s <= b+limit -> 1 次
;   其它            -> 2 次
; 用差分数组统计每个目标和需要的修改次数，取最小值。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize, edx = limit

default rel

section .bss
align 4
mm_diff:
    resd 200005

section .text
global minMoves
minMoves:
    mov     r9, rdi                 ; nums
    mov     r10d, esi               ; n
    mov     r11d, edx               ; limit
    lea     r8, [rel mm_diff]

    ; 清零差分数组 [0, 2*limit+1]
    mov     rdi, r8
    xor     eax, eax
    lea     ecx, [r11*2 + 2]
    rep stosd

    xor     ecx, ecx
.pair:
    lea     eax, [rcx*2]
    cmp     eax, r10d
    jge     .prefix

    mov     eax, r10d
    dec     eax
    sub     eax, ecx                ; j = n-1-i
    mov     esi, [r9 + rcx*4]       ; x
    mov     edx, [r9 + rax*4]       ; y

    cmp     esi, edx
    jle     .ordered
    xchg    esi, edx
.ordered:
    ; a = esi, b = edx
    add     dword [r8 + 8], 2       ; s = 2 起默认需要 2 次

    lea     eax, [rsi + 1]
    sub     dword [r8 + rax*4], 1   ; a+1 起变为 1 次

    lea     eax, [rsi + rdx]
    sub     dword [r8 + rax*4], 1   ; a+b 处变为 0 次
    inc     eax
    add     dword [r8 + rax*4], 1   ; a+b+1 起变回 1 次

    lea     eax, [rdx + r11]
    inc     eax
    add     dword [r8 + rax*4], 1   ; b+limit+1 起变为 2 次

    inc     ecx
    jmp     .pair

.prefix:
    lea     esi, [r11*2]            ; 最大目标和
    xor     edx, edx                ; 当前代价
    mov     ecx, 2
    mov     edi, 0x7fffffff         ; best
.sum_loop:
    cmp     ecx, esi
    jg      .done
    add     edx, [r8 + rcx*4]
    cmp     edx, edi
    jge     .skip
    mov     edi, edx
.skip:
    inc     ecx
    jmp     .sum_loop

.done:
    mov     eax, edi
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
