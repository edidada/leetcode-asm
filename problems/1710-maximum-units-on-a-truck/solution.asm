; LeetCode 1710. Maximum Units on a Truck
; int maximumUnits(int **boxTypes, int boxTypesSize, int *boxTypesColSize, int truckSize)
; 按每箱单元数降序排序，再贪心装车。
;
; System V AMD64 ABI: rdi = boxTypes, esi = n, rdx = colSize, ecx = truckSize

default rel
%define BMAX 1024

section .bss
align 8
bt_rows: resq BMAX

section .text
global maximumUnits
maximumUnits:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15

    mov     r12, rdi                ; boxTypes
    mov     r13d, esi               ; n
    mov     r14d, ecx               ; truckSize
    lea     rbx, [rel bt_rows]

    xor     ecx, ecx
.copy:
    cmp     ecx, r13d
    jge     .sortinit
    movsxd  rax, ecx
    mov     rdx, [r12 + rax*8]
    mov     [rbx + rax*8], rdx
    inc     ecx
    jmp     .copy
.sortinit:
    mov     r8d, 1
.sout:
    cmp     r8d, r13d
    jge     .greedy
    movsxd  rax, r8d
    mov     r9, [rbx + rax*8]
    mov     r10d, [r9 + 4]          ; units
    mov     ecx, r8d
.shift:
    test    ecx, ecx
    jle     .place
    movsxd  rax, ecx
    mov     r11, [rbx + rax*8 - 8]
    mov     edi, [r11 + 4]
    cmp     edi, r10d
    jge     .place
    mov     [rbx + rax*8], r11
    dec     ecx
    jmp     .shift
.place:
    movsxd  rax, ecx
    mov     [rbx + rax*8], r9
    inc     r8d
    jmp     .sout
.greedy:
    xor     eax, eax                ; 总单元数
    xor     ecx, ecx                ; 索引
    mov     r9d, r14d               ; 剩余容量
.gloop:
    cmp     ecx, r13d
    jge     .done
    test    r9d, r9d
    jle     .done
    movsxd  rdx, ecx
    mov     r8, [rbx + rdx*8]
    mov     r10d, [r8]              ; 箱数
    mov     r11d, [r8 + 4]          ; 每箱单元数
    cmp     r10d, r9d
    jle     .all
    mov     r10d, r9d
.all:
    mov     edi, r10d
    imul    edi, r11d
    add     eax, edi
    sub     r9d, r10d
    inc     ecx
    jmp     .gloop
.done:
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits