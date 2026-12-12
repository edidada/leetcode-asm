; LeetCode 2500. Delete Greatest Value in Each Row
; int deleteGreatestValue(int **grid, int gridSize, int *gridColSize)
; 每行降序排序后，逐列取各行最大值求和。
;
; System V AMD64 ABI: rdi = grid, esi = gridSize, rdx = gridColSize

default rel

section .text
global deleteGreatestValue
deleteGreatestValue:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15

    mov     r12, rdi                ; grid
    mov     r13d, esi               ; 行数
    mov     r15d, [rdx]             ; 列数

    xor     ebp, ebp                ; i
.rowloop:
    cmp     ebp, r13d
    jge     .suminit
    movsxd  rax, ebp
    mov     rbx, [r12 + rax*8]
    mov     r8d, 1
.so:
    cmp     r8d, r15d
    jge     .rownext
    movsxd  rax, r8d
    mov     r9d, [rbx + rax*4]
    mov     ecx, r8d
.sh:
    test    ecx, ecx
    jle     .sp
    movsxd  rax, ecx
    mov     r10d, [rbx + rax*4 - 4]
    cmp     r10d, r9d
    jge     .sp
    mov     [rbx + rax*4], r10d
    dec     ecx
    jmp     .sh
.sp:
    movsxd  rax, ecx
    mov     [rbx + rax*4], r9d
    inc     r8d
    jmp     .so
.rownext:
    inc     ebp
    jmp     .rowloop

.suminit:
    xor     eax, eax                ; 总和
    xor     ecx, ecx                ; 列
.jloop:
    cmp     ecx, r15d
    jge     .done
    mov     r11d, 0x80000000        ; 该列最大值
    xor     edx, edx                ; 行
.iloop:
    cmp     edx, r13d
    jge     .jend
    movsxd  r8, edx
    mov     r9, [r12 + r8*8]
    movsxd  r8, ecx
    mov     r10d, [r9 + r8*4]
    cmp     r10d, r11d
    jle     .inext
    mov     r11d, r10d
.inext:
    inc     edx
    jmp     .iloop
.jend:
    add     eax, r11d
    inc     ecx
    jmp     .jloop
.done:
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits