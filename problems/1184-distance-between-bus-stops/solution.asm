; LeetCode 1184. Distance Between Bus Stops
; int distanceBetweenBusStops(int *distance, int distanceSize, int start, int destination)
; 顺时针距离取 start->destination 之间的和，逆时针距离等于总和减去它，取较小者。
;
; System V AMD64 ABI: rdi = distance, esi = distanceSize, edx = start, ecx = destination

default rel

section .text
global distanceBetweenBusStops
distanceBetweenBusStops:
    cmp     edx, ecx
    jle     .ordered
    xchg    edx, ecx
.ordered:
    xor     r8d, r8d                ; 总和
    xor     r9d, r9d                ; 区间和
    xor     eax, eax
.loop:
    cmp     eax, esi
    jge     .done
    movsxd  r10, eax
    mov     r11d, [rdi + r10*4]
    add     r8d, r11d
    cmp     eax, edx
    jl      .next
    cmp     eax, ecx
    jge     .next
    add     r9d, r11d
.next:
    inc     eax
    jmp     .loop
.done:
    mov     eax, r8d
    sub     eax, r9d
    cmp     eax, r9d
    jge     .ret
    mov     r9d, eax
.ret:
    mov     eax, r9d
    ret

section .note.GNU-stack noalloc noexec nowrite progbits