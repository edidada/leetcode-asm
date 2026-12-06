; LeetCode 1496. Path Crossing
; bool isPathCrossing(char *path)
; 用坐标哈希表记录走过的点；每一步移动后若坐标已存在，说明路径交叉。
;
; System V AMD64 ABI: rdi = path, 返回值 al

default rel

section .bss
align 4
path_table:
    resd 32768

section .text
global isPathCrossing
isPathCrossing:
    push    rbx
    mov     r8, rdi                 ; path 游标
    lea     r9, [rel path_table]

    ; 清空哈希表
    lea     rdi, [r9]
    xor     eax, eax
    mov     ecx, 32768
    cld
    rep stosd

    xor     r10d, r10d              ; x
    xor     r11d, r11d              ; y

    ; 插入起点 (0, 0)
    mov     eax, r10d
    add     eax, 10000
    imul    eax, eax, 20001
    mov     ebx, r11d
    add     ebx, 10000
    add     eax, ebx
    call    path_insert

.loop:
    movzx   ecx, byte [r8]
    test    cl, cl
    jz      .no_cross
    inc     r8
    cmp     cl, 'N'
    je      .north
    cmp     cl, 'S'
    je      .south
    cmp     cl, 'E'
    je      .east
    dec     r10d                    ; 'W'
    jmp     .moved
.north:
    inc     r11d
    jmp     .moved
.south:
    dec     r11d
    jmp     .moved
.east:
    inc     r10d
.moved:
    mov     eax, r10d
    add     eax, 10000
    imul    eax, eax, 20001
    mov     ebx, r11d
    add     ebx, 10000
    add     eax, ebx
    call    path_insert
    test    eax, eax
    jnz     .crossed
    jmp     .loop

.crossed:
    mov     eax, 1
    pop     rbx
    ret
.no_cross:
    xor     eax, eax
    pop     rbx
    ret

; 输入: eax = 坐标编码, r9 = 哈希表
; 输出: eax = 1 表示已存在，0 表示已插入
path_insert:
    inc     eax                     ; 0 表示空槽
    mov     ecx, eax
    mov     edx, eax
    imul    edx, edx, -1640531527
    shr     edx, 17
    and     edx, 32767
.probe:
    mov     eax, dword [r9 + rdx*4]
    test    eax, eax
    jz      .empty
    cmp     eax, ecx
    je      .duplicate
    inc     edx
    and     edx, 32767
    jmp     .probe
.empty:
    mov     dword [r9 + rdx*4], ecx
    xor     eax, eax
    ret
.duplicate:
    mov     eax, 1
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
