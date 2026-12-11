; LeetCode 2211. Count Collisions on a Road
; int countCollisions(char* directions)
;
; 会参与碰撞的只有「第一个 R 之后、最后一个 L 之前」这一段里的非 S 车辆。

section .text
global countCollisions
countCollisions:
    xor     eax, eax                 ; n
    xor     r8d, r8d                 ; 第一个 R
    mov     r8d, -1
    xor     r9d, r9d                 ; 最后一个 L
    mov     r9d, -1
    xor     ecx, ecx
.scan:
    movzx   edx, byte [rdi + rcx]
    test    edx, edx
    jz      .scand
    cmp     edx, 'R'
    jne     .notr
    cmp     r8d, -1
    jne     .notr
    mov     r8d, ecx
.notr:
    cmp     edx, 'L'
    jne     .next
    mov     r9d, ecx
.next:
    inc     ecx
    jmp     .scan
.scand:
    cmp     r8d, -1
    je      .zero
    cmp     r9d, -1
    je      .zero
    cmp     r8d, r9d
    jg      .zero
    xor     eax, eax                 ; 结果
    mov     ecx, r8d
.cnt:
    cmp     ecx, r9d
    jg      .done
    movzx   edx, byte [rdi + rcx]
    cmp     edx, 'S'
    je      .nx
    inc     eax
.nx:
    inc     ecx
    jmp     .cnt
.done:
    ret
.zero:
    xor     eax, eax
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
