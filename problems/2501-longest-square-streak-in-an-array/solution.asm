; LeetCode 2501. Longest Square Streak in an Array
; int longestSquareStreak(int *nums, int numsSize)
; 值域不大，用布尔数组标记出现过的值。对每个起始值不断平方，
; 只要平方结果仍在值域内且出现过就继续延伸，记录最长链长。
; 链长至少为 2 才有效，否则返回 -1。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize, 返回值 eax

default rel

section .bss
align 1
lss_present:
    resb 100005

section .text
global longestSquareStreak
longestSquareStreak:
    mov     r9, rdi                 ; nums
    lea     r8, [rel lss_present]
    mov     rdi, r8
    mov     ecx, 100002
    xor     eax, eax
    rep     stosb

    xor     ecx, ecx
.mark:
    cmp     ecx, esi
    jge     .marked
    mov     edx, dword [r9 + rcx*4]
    mov     byte [r8 + rdx], 1
    inc     ecx
    jmp     .mark

.marked:
    mov     r10d, -1                ; best length
    xor     ecx, ecx
.outer:
    cmp     ecx, esi
    jge     .done
    movsxd  rax, dword [r9 + rcx*4]
    cmp     rax, 1
    jle     .next                   ; 1 的平方还是 1，跳过
    mov     r11d, 1
.walk:
    imul    rax, rax
    cmp     rax, 100000
    jg      .walk_done
    cmp     byte [r8 + rax], 0
    je      .walk_done
    inc     r11d
    jmp     .walk
.walk_done:
    cmp     r11d, 2
    jl      .next
    cmp     r11d, r10d
    jle     .next
    mov     r10d, r11d
.next:
    inc     ecx
    jmp     .outer

.done:
    mov     eax, r10d
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
