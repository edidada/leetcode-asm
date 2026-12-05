; LeetCode 2073. Time Needed to Buy Tickets
; int timeRequiredToBuy(int *tickets, int ticketsSize, int k)
; 直接模拟排队：每一轮所有人依次买一张，第 k 个人买完即结束。
;
; System V AMD64 ABI: rdi = tickets, esi = ticketsSize, edx = k, 返回值 eax

default rel

section .text
global timeRequiredToBuy
timeRequiredToBuy:
    mov     r8d, edx                ; k
    xor     r9d, r9d                ; 已用时间

.outer:
    mov     eax, dword [rdi + r8*4]
    test    eax, eax
    jz      .done
    xor     ecx, ecx                ; 队列下标
.inner:
    cmp     ecx, esi
    jge     .outer
    cmp     dword [rdi + rcx*4], 0
    jle     .next
    dec     dword [rdi + rcx*4]
    inc     r9d
    cmp     ecx, r8d
    jne     .next
    cmp     dword [rdi + r8*4], 0
    je      .done
.next:
    inc     ecx
    jmp     .inner

.done:
    mov     eax, r9d
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
