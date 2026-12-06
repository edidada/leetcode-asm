; LeetCode 1717. Maximum Score From Removing Substrings
; int maximumGain(char *s, int x, int y)
; 贪心：先移除价值更高的子串（"ab" 得 x，"ba" 得 y），
; 用栈完成线性删除，再在剩余字符上移除另一种子串。
;
; System V AMD64 ABI: rdi = s, esi = x, edx = y, 返回值 eax

default rel

section .bss
mg_stack:
    resb 100005

section .text
global maximumGain
maximumGain:
    push    rbx
    push    r12
    push    r13
    push    r14

    ; 选择先删除价值更高的组合
    cmp     esi, edx
    jl      .ba_first
    mov     r8d, 'a'                ; 第一组："ab"，收益 x
    mov     r9d, 'b'
    mov     r10d, esi
    mov     r11d, edx
    jmp     .pass1
.ba_first:
    mov     r8d, 'b'                ; 第一组："ba"，收益 y
    mov     r9d, 'a'
    mov     r10d, edx
    mov     r11d, esi

.pass1:
    lea     rbx, [rel mg_stack]
    xor     r13d, r13d              ; 栈长度
    xor     r12d, r12d              ; 得分
.p1_loop:
    movzx   eax, byte [rdi]
    test    eax, eax
    jz      .p1_done
    test    r13d, r13d
    jz      .p1_push
    mov     ecx, r13d
    dec     ecx
    movzx   ecx, byte [rbx + rcx]
    cmp     ecx, r8d
    jne     .p1_push
    cmp     eax, r9d
    jne     .p1_push
    dec     r13d
    add     r12d, r10d
    inc     rdi
    jmp     .p1_loop
.p1_push:
    mov     [rbx + r13], al
    inc     r13d
    inc     rdi
    jmp     .p1_loop

.p1_done:
    ; 在剩余栈内容上删除第二组子串
    mov     r14d, r13d
    xchg    r8b, r9b
    mov     r10d, r11d
    xor     ecx, ecx                ; 读下标
    xor     r13d, r13d              ; 写下标
.p2_loop:
    cmp     ecx, r14d
    jge     .done
    movzx   eax, byte [rbx + rcx]
    inc     ecx
    test    r13d, r13d
    jz      .p2_push
    mov     edx, r13d
    dec     edx
    movzx   edx, byte [rbx + rdx]
    cmp     edx, r8d
    jne     .p2_push
    cmp     eax, r9d
    jne     .p2_push
    dec     r13d
    add     r12d, r10d
    jmp     .p2_loop
.p2_push:
    mov     [rbx + r13], al
    inc     r13d
    jmp     .p2_loop

.done:
    mov     eax, r12d
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
