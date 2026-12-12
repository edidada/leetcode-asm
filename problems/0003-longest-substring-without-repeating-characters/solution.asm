; LeetCode 3. Longest Substring Without Repeating Characters
; int lengthOfLongestSubstring(char *s)
;
; 滑动窗口 + 256 项 last[] 记录每个字符上次出现的下标；
; last[c] >= left 时把左端移到 last[c] + 1，每步更新窗口长度。
;
; System V AMD64 ABI: rdi = s

default rel

section .text

global lengthOfLongestSubstring
lengthOfLongestSubstring:
    push    rbx
    push    r12
    push    r13
    push    r14
    sub     rsp, 1024

    mov     r12, rdi                ; s

    mov     rdi, rsp                ; last[256] 全置 -1
    mov     rax, -1
    mov     ecx, 128
    rep stosq

    xor     ebx, ebx                ; i
    xor     r13d, r13d              ; left
    xor     r14d, r14d              ; best
.loop:
    movzx   eax, byte [r12 + rbx]
    test    al, al
    jz      .done
    mov     edx, dword [rsp + rax*4]
    cmp     edx, r13d
    jl      .nolast
    lea     r13d, [rdx + 1]
.nolast:
    mov     dword [rsp + rax*4], ebx
    mov     ecx, ebx
    sub     ecx, r13d
    inc     ecx
    cmp     ecx, r14d
    jle     .next
    mov     r14d, ecx
.next:
    inc     ebx
    jmp     .loop
.done:
    mov     eax, r14d
    add     rsp, 1024
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
