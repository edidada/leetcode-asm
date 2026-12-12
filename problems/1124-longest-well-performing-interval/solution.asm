; LeetCode 1124. Longest Well-Performing Interval
; int longestWPI(int* hours, int hoursSize)
;
; 把 ">8 小时" 记 +1、否则记 -1，得到前缀和 pre[0..n]。
; 前缀和每次只走一步，所以对每个 j，只要找到最小的 i 使 pre[i] == pre[j]-1，
; 它就是所有满足 pre[i] < pre[j] 的 i 里最小的那个，j-i 即答案候选。
; first[v] 记录前缀和 v 第一次出现的下标（v 偏移 n 后作为数组下标）。

section .bss
align 4
wpi_first: resd 20012

section .text
global longestWPI
longestWPI:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 8

    mov     rbx, rdi
    mov     r12d, esi
    lea     r13, [rel wpi_first]

    mov     ecx, 20012
    mov     eax, -1
    lea     rdi, [rel wpi_first]
    rep stosd

    movsxd  rax, r12d
    mov     dword [r13 + rax*4], 0

    xor     r14d, r14d
    xor     r15d, r15d
    mov     ebp, 1
.loop:
    cmp     ebp, r12d
    jg      .done
    movsxd  rax, ebp
    mov     edx, [rbx + rax*4 - 4]
    cmp     edx, 8
    jle     .neg
    inc     r14d
    jmp     .store
.neg:
    dec     r14d
.store:
    lea     eax, [r14d + r12d]
    movsxd  rax, eax
    cmp     dword [r13 + rax*4], -1
    jne     .try
    mov     [r13 + rax*4], ebp
.try:
    test    r14d, r14d
    jle     .look
    mov     eax, ebp
    cmp     eax, r15d
    jle     .look
    mov     r15d, eax
.look:
    lea     eax, [r14d + r12d - 1]
    test    eax, eax
    js      .next
    movsxd  rax, eax
    mov     edx, [r13 + rax*4]
    cmp     edx, -1
    je      .next
    mov     eax, ebp
    sub     eax, edx
    cmp     eax, r15d
    jle     .next
    mov     r15d, eax
.next:
    inc     ebp
    jmp     .loop
.done:
    mov     eax, r15d
    add     rsp, 8
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits