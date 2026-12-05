; LeetCode 1422. Maximum Score After Splitting a String
; int maxScore(char *s)
; 统计整个字符串中 '1' 的总数；从左到右扫描分割点，
; 左边遇到 '0' 则左侧零的个数加一，遇到 '1' 则右侧一的个数减一，
; 每个分割点得分 = 左侧零个数 + 右侧一个数，取最大值。
;
; System V AMD64 ABI: rdi = s, 返回值 eax

default rel

section .text
global maxScore
maxScore:
    xor     ecx, ecx                ; length
.len:
    cmp     byte [rdi + rcx], 0
    je      .len_done
    inc     ecx
    jmp     .len
.len_done:
    xor     r8d, r8d                ; total ones
    xor     edx, edx
.count:
    cmp     edx, ecx
    jge     .split_init
    cmp     byte [rdi + rdx], '1'
    jne     .c_next
    inc     r8d
.c_next:
    inc     edx
    jmp     .count

.split_init:
    xor     r9d, r9d                ; zeros on the left
    xor     eax, eax                ; best score
    xor     edx, edx                ; split index
.split:
    lea     r10d, [rcx - 1]
    cmp     edx, r10d
    jge     .done
    cmp     byte [rdi + rdx], '0'
    jne     .is_one
    inc     r9d
    jmp     .score
.is_one:
    dec     r8d
.score:
    mov     r10d, r9d
    add     r10d, r8d
    cmp     r10d, eax
    jle     .s_next
    mov     eax, r10d
.s_next:
    inc     edx
    jmp     .split

.done:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
