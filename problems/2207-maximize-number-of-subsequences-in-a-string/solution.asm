; LeetCode 2207. Maximize Number of Subsequences in a String
; long long maximumSubsequenceCount(char *text, char *pattern)
; 先统计 text 中已有的 "pattern" 子序列数；插入一个字符只有两种最优选择：
; 在开头插入 pattern[0]（新增 count(pattern[1]) 个）或在末尾插入
; pattern[1]（新增 count(pattern[0]) 个）。若两个字符相同则答案为 C(c+1, 2)。
;
; System V AMD64 ABI: rdi = text, rsi = pattern

default rel

section .text
global maximumSubsequenceCount
maximumSubsequenceCount:
    mov     al, byte [rsi]          ; pattern[0]
    mov     dl, byte [rsi + 1]      ; pattern[1]
    cmp     al, dl
    je      .same

    xor     r8d, r8d                ; 已见 pattern[0] 的个数
    xor     r9d, r9d                ; 子序列总数
    xor     r10d, r10d              ; pattern[1] 的个数
    mov     rcx, rdi
.scan:
    mov     r11b, byte [rcx]
    test    r11b, r11b
    jz      .scanned
    cmp     r11b, al
    jne     .not_first
    inc     r8d
    jmp     .next
.not_first:
    cmp     r11b, dl
    jne     .next
    add     r9, r8
    inc     r10d
.next:
    inc     rcx
    jmp     .scan

.scanned:
    mov     eax, r8d
    cmp     eax, r10d
    cmovl   eax, r10d
    add     rax, r9
    ret

.same:
    xor     ecx, ecx
    mov     rdx, rdi
.scan_same:
    mov     r8b, byte [rdx]
    test    r8b, r8b
    jz      .same_done
    cmp     r8b, al
    jne     .same_next
    inc     ecx
.same_next:
    inc     rdx
    jmp     .scan_same
.same_done:
    movsxd  rax, ecx
    lea     rcx, [rax + 1]
    imul    rax, rcx
    shr     rax, 1                  ; c * (c + 1) / 2
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
