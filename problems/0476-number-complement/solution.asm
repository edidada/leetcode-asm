; LeetCode 476. Number Complement
; int findComplement(int num)
;
; 按位宽构造全 1 掩码，取反后与掩码相与，去掉高位符号位的影响。

default rel

section .text

global findComplement
findComplement:
    mov     ecx, edi
    xor     edx, edx
.loop:
    test    ecx, ecx
    jz      .done
    lea     edx, [rdx*2 + 1]
    shr     ecx, 1
    jmp     .loop
.done:
    mov     eax, edi
    not     eax
    and     eax, edx
    ret
