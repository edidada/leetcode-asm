; LeetCode 3153. Sum of Digit Differences of All Pairs
; long long sumDigitDifferences(int *nums, int numsSize)
; 对每个十进制位统计 0..9 的出现次数。
; 该位对答案的贡献是所有不同数字对的数量之和：sum(cnt[a]*cnt[b])，a < b。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize, 返回值 rax

default rel

section .text
global sumDigitDifferences
sumDigitDifferences:
    sub     rsp, 400                ; counts[10][10]，共 100 个 dword
    xor     eax, eax
.clr:
    cmp     eax, 100
    jge     .count_init
    mov     dword [rsp + rax*4], 0
    inc     eax
    jmp     .clr
.count_init:
    xor     ecx, ecx                ; i
.num:
    cmp     ecx, esi
    jge     .sum_init
    mov     eax, dword [rdi + rcx*4]
    mov     r8d, 10                 ; 剩余位数
.digit:
    test    r8d, r8d
    jz      .num_next
    xor     edx, edx
    mov     r9d, 10
    div     r9d                     ; edx = 当前位数字
    mov     r10d, 10
    sub     r10d, r8d               ; pos
    imul    r10d, r10d, 10
    add     r10d, edx
    inc     dword [rsp + r10*4]
    dec     r8d
    jmp     .digit
.num_next:
    inc     ecx
    jmp     .num
.sum_init:
    xor     eax, eax                ; 64 位答案
    xor     ecx, ecx                ; pos
.pos:
    cmp     ecx, 10
    jge     .done
    xor     edx, edx                ; d1
.d1:
    cmp     edx, 10
    jge     .pos_next
    lea     r8d, [rdx + 1]          ; d2
.d2:
    cmp     r8d, 10
    jge     .d1_next
    imul    r9d, ecx, 10
    add     r9d, edx
    mov     r10d, dword [rsp + r9*4]
    imul    r9d, ecx, 10
    add     r9d, r8d
    mov     r11d, dword [rsp + r9*4]
    imul    r10, r11
    add     rax, r10
    inc     r8d
    jmp     .d2
.d1_next:
    inc     edx
    jmp     .d1
.pos_next:
    inc     ecx
    jmp     .pos
.done:
    add     rsp, 400
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
