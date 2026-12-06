; LeetCode 1785. Minimum Elements to Add to Form a Given Sum
; int minElements(int *nums, int numsSize, int limit, int goal)
; 当前和为 sum，需要补上 |goal - sum|。每个新元素绝对值不超过 limit，
; 因此答案是 ceil(|goal - sum| / limit)。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize, edx = limit, ecx = goal

default rel

section .text
global minElements
minElements:
    movsxd  r8, ecx                 ; goal
    xor     eax, eax                ; sum
    xor     r9d, r9d
.sum:
    cmp     r9d, esi
    jge     .sum_done
    movsxd  r10, dword [rdi + r9*4]
    add     rax, r10
    inc     r9d
    jmp     .sum

.sum_done:
    sub     r8, rax                 ; goal - sum
    mov     rax, r8
    sar     rax, 63
    xor     r8, rax
    sub     r8, rax                 ; |goal - sum|

    movsxd  r9, edx                 ; limit
    mov     rax, r8
    add     rax, r9
    dec     rax                     ; diff + limit - 1
    xor     edx, edx
    div     r9
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
