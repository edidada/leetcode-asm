; LeetCode 1404. Number of Steps to Reduce a Number in Binary Representation to One
; int numSteps(char *s)
; 从最低位向最高位模拟，用 carry 表示来自低位的进位。
; 当前位为奇数时需要先加一再除以二（两步），为偶数时直接除以二（一步）。
; 最高位处理完后，如果仍有进位，还需要额外一步。
;
; System V AMD64 ABI: rdi = s, 返回值 eax

default rel

section .text
global numSteps
numSteps:
    xor     ecx, ecx
.len:
    cmp     byte [rdi + rcx], 0
    je      .start
    inc     ecx
    jmp     .len

.start:
    cmp     ecx, 1
    jle     .zero
    dec     ecx                     ; 从最低位开始的下标
    xor     eax, eax                ; 步数
    xor     edx, edx                ; 进位

.loop:
    test    ecx, ecx
    jz      .finish
    movzx   r8d, byte [rdi + rcx]
    sub     r8d, '0'
    add     r8d, edx

    cmp     r8d, 1
    je      .odd

    inc     eax                     ; 偶数：直接除以 2
    jmp     .next
.odd:
    add     eax, 2                  ; 奇数：加一后再除以 2
    mov     edx, 1
.next:
    dec     ecx
    jmp     .loop

.finish:
    add     eax, edx
    ret

.zero:
    xor     eax, eax
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
