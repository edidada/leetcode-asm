; LeetCode 4020. Elevator Requests I
; int elevatorRequests(int n, int *requests, int requestsSize)
; 从 0 层出发，按顺序累加相邻请求之间的楼层差。
;
; System V AMD64 ABI: edi = n, rsi = requests, edx = requestsSize

default rel

section .text
global elevatorRequests
elevatorRequests:
    xor     r8d, r8d                ; 总时间
    xor     r9d, r9d                ; 当前楼层
    xor     ecx, ecx
.loop:
    cmp     ecx, edx
    jge     .done
    movsxd  rax, ecx
    mov     eax, [rsi + rax*4]      ; 目标楼层
    mov     r10d, eax
    sub     r10d, r9d
    mov     r11d, r10d
    neg     r11d
    cmp     r10d, 0
    jge     .pos
    mov     r10d, r11d
.pos:
    add     r8d, r10d
    mov     r9d, eax
    inc     ecx
    jmp     .loop
.done:
    mov     eax, r8d
    ret

section .note.GNU-stack noalloc noexec nowrite progbits