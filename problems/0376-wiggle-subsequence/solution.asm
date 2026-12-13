; 376. Wiggle Subsequence -- 贪心统计拐点
default rel
section .text
global wiggleMaxLength
wiggleMaxLength:
    mov     eax, 1
    cmp     esi, 2
    jl      .ret
    mov     eax, 1                  ; up
    mov     edx, 1                  ; down
    mov     ecx, 1
.loop:
    cmp     ecx, esi
    jge     .done
    mov     r8d, [rdi + rcx*4]
    movsxd  r9, ecx
    mov     r10d, [rdi + r9*4 - 4]
    cmp     r8d, r10d
    jle     .chkdown
    mov     r11d, edx
    inc     r11d
    mov     eax, r11d
    jmp     .next
.chkdown:
    jge     .next
    mov     r11d, eax
    inc     r11d
    mov     edx, r11d
.next:
    inc     ecx
    jmp     .loop
.done:
    cmp     eax, edx
    jge     .ret
    mov     eax, edx
.ret:
    ret