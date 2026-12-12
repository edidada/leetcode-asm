; LeetCode 995. Minimum Number of K Consecutive Bit Flips
; int minKBitFlips(int* nums, int numsSize, int k)
;
; 从左到右贪心：当前位置的值 = 原值 xor 当前覆盖它的翻转次数奇偶。
; 若为 0 就必须从这里开始翻一次，用差分数组记录翻转的结束位置。

section .bss
align 4
flip: resd 30002

section .text
global minKBitFlips
minKBitFlips:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15

    mov     rbx, rdi
    mov     r12d, esi
    mov     r13d, edx

    lea     rdi, [rel flip]
    xor     eax, eax
    mov     ecx, r12d
    add     ecx, 2
    rep stosd

    xor     r14d, r14d
    xor     r15d, r15d
    xor     ebp, ebp
.loop:
    cmp     r14d, r12d
    jge     .done
    movsxd  rax, r14d
    lea     rcx, [rel flip]
    mov     edx, [rcx + rax*4]
    xor     r15d, edx
    mov     edx, [rbx + rax*4]
    xor     edx, r15d
    jnz     .next
    mov     eax, r14d
    add     eax, r13d
    cmp     eax, r12d
    jg      .bad
    inc     ebp
    xor     r15d, 1
    movsxd  rdx, eax
    lea     rcx, [rel flip]
    xor     dword [rcx + rdx*4], 1
.next:
    inc     r14d
    jmp     .loop
.done:
    mov     eax, ebp
    jmp     .out
.bad:
    mov     eax, -1
.out:
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits