; LeetCode 2193. Minimum Number of Moves to Make Palindrome
; int minMovesToMakePalindrome(char* s)
;
; 双指针贪心：左端字符在右侧找最近的同字符并冒泡到对称位置；
; 若找不到（该字符就是唯一落单的中间字符），与右邻交换一次。

section .bss
buf93: resb 2005

section .text
global minMovesToMakePalindrome
minMovesToMakePalindrome:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15
    push    rbp
    lea     rbx, [rel buf93]
    xor     ecx, ecx
.cp:
    movzx   eax, byte [rdi + rcx]
    mov     [rbx + rcx], al
    test    eax, eax
    jz      .cpd
    inc     ecx
    jmp     .cp
.cpd:
    mov     r12d, ecx                ; n
    xor     r13d, r13d               ; moves
    xor     r14d, r14d               ; i
.outer:
    mov     eax, r12d
    shr     eax, 1
    cmp     r14d, eax
    jge     .done
    mov     r15d, r12d
    dec     r15d
    sub     r15d, r14d               ; j = n-1-i
    movsxd  rax, r14d
    movzx   r8d, byte [rbx + rax]
    movsxd  rax, r15d
    movzx   r9d, byte [rbx + rax]
    cmp     r8d, r9d
    je      .nexti
    ; 从右往左找同字符
    mov     ecx, r15d
    dec     ecx
.find:
    cmp     ecx, r14d
    jle     .lone
    movsxd  rax, ecx
    movzx   r9d, byte [rbx + rax]
    cmp     r9d, r8d
    je      .bubble
    dec     ecx
    jmp     .find
.lone:
    ; s[i] 是落单的中间字符：与右邻交换
    movsxd  rax, r14d
    movzx   r9d, byte [rbx + rax]
    movzx   r10d, byte [rbx + rax + 1]
    mov     [rbx + rax], r10b
    mov     [rbx + rax + 1], r9b
    inc     r13d
    jmp     .outer
.bubble:
    mov     ebp, ecx                 ; k
.bub:
    cmp     ebp, r15d
    jge     .bubd
    movsxd  rax, ebp
    movzx   r9d, byte [rbx + rax]
    movzx   r10d, byte [rbx + rax + 1]
    mov     [rbx + rax], r10b
    mov     [rbx + rax + 1], r9b
    inc     ebp
    jmp     .bub
.bubd:
    mov     eax, r15d
    sub     eax, ecx
    add     r13d, eax
.nexti:
    inc     r14d
    jmp     .outer
.done:
    mov     eax, r13d
    pop     rbp
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
