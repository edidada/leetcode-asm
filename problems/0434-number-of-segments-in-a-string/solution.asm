; LeetCode 434. Number of Segments in a String
; int countSegments(char *s)
;
; 逐字符扫描，从空白进入非空白时计数加一。

default rel

section .text

global countSegments
countSegments:
    xor     eax, eax
    xor     ecx, ecx
.loop:
    movzx   edx, byte [rdi]
    test    dl, dl
    jz      .done
    cmp     dl, 32
    je      .sp
    test    ecx, ecx
    jnz     .nw
    inc     eax
    mov     ecx, 1
    jmp     .nw
.sp:
    xor     ecx, ecx
.nw:
    inc     rdi
    jmp     .loop
.done:
    ret
