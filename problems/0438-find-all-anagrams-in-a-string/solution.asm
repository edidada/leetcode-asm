; LeetCode 438. Find All Anagrams in a String
; int *findAnagrams(char *s, char *p, int *returnSize)
; 定长滑动窗口 + 26 个字母计数，常数时间判断窗口是否为 p 的排列。
default rel

section .bss
cnt438:     resd 26
out438:     resd 100005

section .text
global findAnagrams

findAnagrams:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15

    mov     r12, rdi                ; s
    mov     r13, rsi                ; p
    mov     r14, rdx                ; returnSize

    xor     ecx, ecx
.plen:
    cmp     byte [r13 + rcx], 0
    je      .plend
    inc     ecx
    jmp     .plen
.plend:
    mov     r15d, ecx               ; plen

    xor     edx, edx
.slen:
    cmp     byte [r12 + rdx], 0
    je      .slend
    inc     edx
    jmp     .slen
.slend:
    mov     ebp, edx                ; slen

    lea     rbx, [cnt438]
    xor     ecx, ecx
.zloop:
    cmp     ecx, 26
    jge     .zdone
    mov     dword [rbx + rcx*4], 0
    inc     ecx
    jmp     .zloop
.zdone:
    xor     ecx, ecx
.pc:
    cmp     ecx, r15d
    jge     .pcdone
    movzx   eax, byte [r13 + rcx]
    sub     eax, 'a'
    inc     dword [rbx + rax*4]
    inc     ecx
    jmp     .pc
.pcdone:
    test    r15d, r15d
    jz      .empty
    cmp     ebp, r15d
    jl      .empty

    xor     r8d, r8d                ; matches：计数为 0 的字母个数
    xor     ecx, ecx
.m0:
    cmp     ecx, 26
    jge     .m0done
    cmp     dword [rbx + rcx*4], 0
    jne     .m0n
    inc     r8d
.m0n:
    inc     ecx
    jmp     .m0
.m0done:
    xor     r9d, r9d                ; i
    xor     r10d, r10d              ; 输出个数
    lea     r11, [out438]
.wloop:
    cmp     r9d, ebp
    jge     .wdone
    movzx   eax, byte [r12 + r9]
    sub     eax, 'a'
    mov     edx, [rbx + rax*4]
    cmp     edx, 0
    jne     .addnonz
    dec     r8d
.addnonz:
    dec     edx
    mov     [rbx + rax*4], edx
    cmp     edx, 0
    jne     .adddone
    inc     r8d
.adddone:
    mov     ecx, r9d
    sub     ecx, r15d
    js      .check
    movzx   eax, byte [r12 + rcx]
    sub     eax, 'a'
    mov     edx, [rbx + rax*4]
    cmp     edx, 0
    jne     .remnonz
    dec     r8d
.remnonz:
    inc     edx
    mov     [rbx + rax*4], edx
    cmp     edx, 0
    jne     .check
    inc     r8d
.check:
    cmp     r8d, 26
    jne     .wnext
    mov     eax, r9d
    sub     eax, r15d
    inc     eax
    mov     [r11 + r10*4], eax
    inc     r10d
.wnext:
    inc     r9d
    jmp     .wloop
.wdone:
    mov     [r14], r10d
    mov     rax, r11
    jmp     .ep
.empty:
    mov     dword [r14], 0
    lea     rax, [out438]
.ep:
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits