; LeetCode 2332. The Latest Time to Catch a Bus
; int latestTimeCatchTheBus(int *buses, int busesSize,
;                           int *passengers, int passengersSize, int capacity)
; 先把公交车和乘客按时间排序，再依次模拟每辆车载客。
; 最后一辆车若还有空位，就从末班车发车时刻向前找没有被乘客占用的时刻；
; 若已满，则从最后上车的乘客时刻向前找。
;
; System V AMD64 ABI: rdi = buses, esi = busesSize, rdx = passengers,
;                     ecx = passengersSize, r8d = capacity

default rel

section .text
global latestTimeCatchTheBus
latestTimeCatchTheBus:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15
    mov     r12, rdi                ; buses
    mov     r13d, esi               ; busesSize
    mov     r14, rdx                ; passengers
    mov     r15d, ecx               ; passengersSize
    mov     ebx, r8d                ; capacity

    mov     rdi, r12
    xor     esi, esi
    lea     edx, [r13 - 1]
    call    sort_int

    mov     rdi, r14
    xor     esi, esi
    lea     edx, [r15 - 1]
    call    sort_int

    xor     r9d, r9d                ; passenger index
    xor     r10d, r10d              ; seats left on the last bus
    xor     ecx, ecx                ; bus index
.bus_loop:
    cmp     ecx, r13d
    jge     .sim_done
    mov     r10d, ebx               ; reset capacity
    mov     r11d, [r12 + rcx*4]     ; departure time
.board:
    test    r10d, r10d
    jle     .next_bus
    cmp     r9d, r15d
    jge     .next_bus
    mov     eax, [r14 + r9*4]
    cmp     eax, r11d
    jg      .next_bus
    dec     r10d
    inc     r9d
    jmp     .board
.next_bus:
    inc     ecx
    jmp     .bus_loop
.sim_done:
    dec     r9d                     ; last seated passenger index
    mov     eax, [r12 + r13*4 - 4]  ; last bus departure time
    test    r10d, r10d
    jg      .walk
    mov     eax, [r14 + r9*4]       ; last passenger on the last bus
.walk:
    cmp     r9d, 0
    jl      .done
    cmp     eax, [r14 + r9*4]
    jne     .done
    dec     eax
    dec     r9d
    jmp     .walk
.done:
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

; void sort_int(int *arr, int lo, int hi)
; 原地快速排序（Hoare 划分，取中间元素作为枢轴）。
sort_int:
    cmp     esi, edx
    jge     .ret
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15
    mov     r12d, esi               ; lo
    mov     r13d, edx               ; hi
    mov     eax, esi
    add     eax, edx
    sar     eax, 1
    mov     r14d, [rdi + rax*4]     ; pivot
    mov     ebx, esi                ; i
    mov     r8d, edx                ; j
.part:
    cmp     ebx, r8d
    jg      .split
.l1:
    cmp     dword [rdi + rbx*4], r14d
    jge     .l2
    inc     ebx
    jmp     .l1
.l2:
    cmp     dword [rdi + r8*4], r14d
    jle     .l3
    dec     r8d
    jmp     .l2
.l3:
    cmp     ebx, r8d
    jg      .split
    mov     eax, [rdi + rbx*4]
    mov     ecx, [rdi + r8*4]
    mov     [rdi + rbx*4], ecx
    mov     [rdi + r8*4], eax
    inc     ebx
    dec     r8d
    jmp     .part
.split:
    mov     r15d, r8d               ; left part end
    cmp     r12d, r15d
    jge     .no_left
    mov     esi, r12d
    mov     edx, r15d
    call    sort_int
.no_left:
    cmp     ebx, r13d
    jge     .fin
    mov     esi, ebx
    mov     edx, r13d
    call    sort_int
.fin:
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
.ret:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
