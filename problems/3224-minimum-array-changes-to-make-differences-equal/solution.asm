; LeetCode 3224. Minimum Array Changes to Make Differences Equal
; int minChanges(int *nums, int numsSize, int k)
; 考虑对称对 (nums[i], nums[n-1-i])，i = 0 .. n/2-1。
; 对目标差值 x：
;   原差值等于 x          -> 0 次修改
;   x <= max(max, k-min)  -> 1 次修改
;   否则                   -> 2 次修改
; 用差分数组统计每个 x 可做到的“最多 1 次修改”的对数，再叠加差值恰好为 x 的对数，
; 最大化不变/少改的对数。

default rel

section .bss
align 8
mch_diff:
    resd 100005
mch_eq:
    resd 100005

section .text
global minChanges
minChanges:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15

    mov     rbx, rdi                ; nums
    mov     r12d, edx               ; k
    mov     r13d, esi
    shr     r13d, 1                 ; 对数
    test    esi, esi
    jle     .zero

    lea     r8, [rel mch_diff]
    lea     r9, [rel mch_eq]
    mov     ecx, r12d
    add     ecx, 2
    mov     rdi, r8
    xor     eax, eax
    rep stosd
    mov     ecx, r12d
    add     ecx, 2
    mov     rdi, r9
    xor     eax, eax
    rep stosd

    xor     r14d, r14d              ; 下标 i
.pair:
    mov     eax, esi
    shr     eax, 1
    cmp     r14d, eax
    jge     .scan_init
    mov     r10d, dword [rbx + r14 * 4]       ; a = nums[i]
    mov     eax, esi
    sub     eax, r14d
    dec     eax
    mov     r11d, dword [rbx + rax * 4]       ; b = nums[n-1-i]

    mov     eax, r10d
    sub     eax, r11d
    mov     edx, eax
    sar     edx, 31
    xor     eax, edx
    sub     eax, edx                ; d = |a-b|
    inc     dword [r9 + rax * 4]

    mov     ecx, r10d
    cmp     ecx, r11d
    cmovl   ecx, r11d               ; max(a,b)
    mov     edx, r10d
    cmp     edx, r11d
    cmovg   edx, r11d               ; min(a,b)

    mov     eax, r12d
    sub     eax, edx                ; k - min
    cmp     eax, ecx
    cmovl   eax, ecx                ; cap = max(max, k-min)
    cmp     eax, r12d
    jle     .cap_ok
    mov     eax, r12d
.cap_ok:
    inc     dword [r8]              ; [0, cap] 全部 +1
    mov     edx, eax
    inc     edx
    cmp     edx, r12d
    jg      .no_dec
    dec     dword [r8 + rdx * 4]
.no_dec:
    inc     r14d
    jmp     .pair

.scan_init:
    xor     ecx, ecx                ; x
    xor     eax, eax                ; 前缀“最多 1 次修改”的对数
    xor     r15d, r15d              ; 最佳覆盖对数
.scan:
    cmp     ecx, r12d
    jg      .fin
    add     eax, dword [r8 + rcx * 4]
    mov     edx, eax
    add     edx, dword [r9 + rcx * 4]
    cmp     edx, r15d
    cmovg   r15d, edx
    inc     ecx
    jmp     .scan
.fin:
    mov     eax, r13d
    add     eax, eax
    sub     eax, r15d
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret
.zero:
    xor     eax, eax
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
