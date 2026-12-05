; LeetCode 2103. Rings and Rods
; int countPoints(char *rings)
; 每个杆用 3 个标志位记录是否出现过 R/G/B，最后统计三种颜色都出现的杆数。
;
; System V AMD64 ABI: rdi = rings, 返回值 eax

default rel

section .text
global countPoints
countPoints:
    sub     rsp, 64
    mov     r9, rdi                 ; rings
    mov     r8, rsp                 ; 10 个杆，每个 4 字节
    xor     eax, eax
    mov     ecx, 16
    mov     rdi, r8
    rep stosd                       ; 清零 64 字节

    xor     ecx, ecx
.loop:
    mov     al, byte [r9 + rcx]
    test    al, al
    jz      .count
    movzx   edx, byte [r9 + rcx + 1]
    sub     edx, '0'                ; 杆编号
    cmp     al, 'R'
    je      .red
    cmp     al, 'G'
    je      .green
    or      byte [r8 + rdx*4 + 2], 1 ; B
    jmp     .next
.red:
    or      byte [r8 + rdx*4], 1
    jmp     .next
.green:
    or      byte [r8 + rdx*4 + 1], 1
.next:
    add     ecx, 2
    jmp     .loop

.count:
    xor     eax, eax
    xor     ecx, ecx
.cl:
    cmp     ecx, 10
    jge     .done
    mov     edx, dword [r8 + rcx*4]
    cmp     edx, 0x010101           ; 三种颜色都出现过
    jne     .cn
    inc     eax
.cn:
    inc     ecx
    jmp     .cl

.done:
    add     rsp, 64
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
