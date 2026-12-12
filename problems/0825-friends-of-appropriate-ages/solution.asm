; LeetCode 825. Friends Of Appropriate Ages
; int numFriendRequests(int* ages, int agesSize)
;
; 对每个年龄 a，可以发请求的对象年龄 b 满足 b > a/2 + 7 且 b <= a。
; 用年龄频次 + 前缀和，一次统计。

%define MAXA 121

section .bss
align 4
cnt: resd MAXA
pre: resd MAXA

section .text
global numFriendRequests
numFriendRequests:
    push    rbx
    lea     rbx, [rel cnt]
    xor     eax, eax
    mov     ecx, MAXA*2
.clr:
    mov     dword [rbx], 0
    add     rbx, 4
    dec     ecx
    jnz     .clr

    lea     rbx, [rel cnt]
    xor     ecx, ecx
.count:
    cmp     ecx, esi
    jge     .prefix
    movsxd  rax, ecx
    mov     eax, [rdi + rax*4]
    inc     dword [rbx + rax*4]
    inc     ecx
    jmp     .count

.prefix:
    lea     r8, [rel pre]
    xor     ecx, ecx
    xor     r9d, r9d
.pl:
    cmp     ecx, MAXA
    jge     .sum
    mov     eax, [rbx + rcx*4]
    add     r9d, eax
    mov     [r8 + rcx*4], r9d
    inc     ecx
    jmp     .pl

.sum:
    xor     r9d, r9d           ; 答案
    mov     ecx, 1
.sl:
    cmp     ecx, MAXA
    jge     .done
    mov     eax, [rbx + rcx*4]
    test    eax, eax
    jz      .next
    ; lo = ecx/2 + 7
    mov     edx, ecx
    shr     edx, 1
    add     edx, 7
    ; 允许 b in (lo, ecx] -> 数量 = pre[ecx] - pre[lo]，再去掉自己
    mov     r10d, [r8 + rcx*4]
    cmp     edx, 0
    jl      .nolow
    movsxd  r11, edx
    sub     r10d, [r8 + r11*4]
    jmp     .sub1
.nolow:
.sub1:
    sub     r10d, 1
    test    r10d, r10d
    jle     .next
    imul    eax, r10d
    add     r9d, eax
.next:
    inc     ecx
    jmp     .sl
.done:
    mov     eax, r9d
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits