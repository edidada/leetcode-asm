; LeetCode 3545. Minimum Deletions for At Most K Distinct Characters
; int minDeletion(char *s, int k)
; 统计每个字母的频率，降序排序后保留出现次数最多的 k 种，删除其余字符。
;
; System V AMD64 ABI: rdi = s, esi = k

default rel

section .text
global minDeletion
minDeletion:
    sub     rsp, 104                ; int counts[26]
    mov     r8, rdi                 ; s
    mov     rdi, rsp
    xor     eax, eax
    mov     ecx, 26
    rep     stosd

    xor     ecx, ecx
.count:
    movzx   eax, byte [r8 + rcx]
    test    al, al
    jz      .sort
    sub     eax, 'a'
    inc     dword [rsp + rax*4]
    inc     ecx
    jmp     .count

.sort:
    xor     ecx, ecx                ; i = 0
.outer:
    cmp     ecx, 25
    jge     .sum
    mov     edx, ecx                ; index of maximum
    lea     r9d, [rcx + 1]          ; j = i + 1
.inner:
    cmp     r9d, 26
    jge     .swap
    mov     eax, dword [rsp + r9*4]
    cmp     eax, dword [rsp + rdx*4]
    jle     .inner_next
    mov     edx, r9d
.inner_next:
    inc     r9d
    jmp     .inner
.swap:
    cmp     edx, ecx
    je      .outer_next
    mov     eax, dword [rsp + rcx*4]
    mov     r10d, dword [rsp + rdx*4]
    mov     dword [rsp + rcx*4], r10d
    mov     dword [rsp + rdx*4], eax
.outer_next:
    inc     ecx
    jmp     .outer

.sum:
    mov     ecx, esi                ; keep the k most frequent letters
    xor     eax, eax
.sum_loop:
    cmp     ecx, 26
    jge     .done
    add     eax, dword [rsp + rcx*4]
    inc     ecx
    jmp     .sum_loop

.done:
    add     rsp, 104
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
