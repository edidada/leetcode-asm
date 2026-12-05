; LeetCode 2515. Shortest Distance to Target String in a Circular Array
; int closetTarget(char **words, int wordsSize, char *target, int startIndex)
; 对每个等于 target 的下标，计算顺时针与逆时针的环形距离，取较小值；
; 所有匹配项中的最小值即为答案，若不存在则返回 -1。
;
; System V AMD64 ABI: rdi = words, esi = wordsSize, rdx = target, ecx = startIndex

default rel

section .text
global closetTarget
closetTarget:
    mov     r8, rdi                 ; words
    mov     r9d, esi                ; n
    mov     r10, rdx                ; target
    mov     r11d, ecx               ; startIndex
    mov     esi, 0x7fffffff         ; best distance
    xor     ecx, ecx                ; index

.loop:
    cmp     ecx, r9d
    jge     .done
    mov     rdi, qword [r8 + rcx*8]
    mov     rax, r10

.chars:
    movzx   edx, byte [rdi]
    cmp     dl, byte [rax]
    jne     .next
    test    dl, dl
    jz      .match
    inc     rdi
    inc     rax
    jmp     .chars

.match:
    mov     edx, ecx
    sub     edx, r11d               ; 顺时针距离
    jge     .forward_ok
    add     edx, r9d
.forward_ok:
    mov     eax, r11d
    sub     eax, ecx                ; 逆时针距离
    jge     .backward_ok
    add     eax, r9d
.backward_ok:
    cmp     edx, eax
    jle     .use_forward
    mov     edx, eax
.use_forward:
    cmp     edx, esi
    jge     .next
    mov     esi, edx

.next:
    inc     ecx
    jmp     .loop

.done:
    cmp     esi, 0x7fffffff
    jne     .ret
    mov     esi, -1
.ret:
    mov     eax, esi
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
