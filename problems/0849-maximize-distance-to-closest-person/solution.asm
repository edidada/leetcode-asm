; LeetCode 849. Maximize Distance to Closest Person
; int maxDistToClosest(int* seats, int seatsSize)
;
; 三种空隙：最左、最右、两人之间（长度 len 的空隙答案为 (len+1)/2）。

section .text
global maxDistToClosest
maxDistToClosest:
    mov     r8d, -1            ; 上一个 1 的下标
    xor     r9d, r9d           ; 答案
    xor     ecx, ecx
.scan:
    cmp     ecx, esi
    jge     .tail
    movsxd  rax, ecx
    cmp     dword [rdi + rax*4], 1
    jne     .sn
    cmp     r8d, -1
    jne     .mid
    mov     r9d, ecx
    jmp     .setp
.mid:
    mov     eax, ecx
    sub     eax, r8d
    inc     eax
    shr     eax, 1
    cmp     eax, r9d
    jle     .setp
    mov     r9d, eax
.setp:
    mov     r8d, ecx
.sn:
    inc     ecx
    jmp     .scan
.tail:
    test    r8d, r8d
    js      .done
    mov     eax, esi
    dec     eax
    sub     eax, r8d
    cmp     eax, r9d
    jle     .done
    mov     r9d, eax
.done:
    mov     eax, r9d
    ret

section .note.GNU-stack noalloc noexec nowrite progbits