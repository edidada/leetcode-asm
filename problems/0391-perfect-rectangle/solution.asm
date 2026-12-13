; LeetCode 391. Perfect Rectangle
; bool isRectangleCover(int **rectangles, int rectanglesSize, int *rectanglesColSize)
; 面积和等于外包矩形面积，且四个角点恰好奇数度出现（其余角点偶数度）。
;
; 把每个角点编码成 64 位键 (x<<32)|y，排序后按奇偶校验扫描。

default rel

extern malloc
extern qsort

section .text
global isRectangleCover
isRectangleCover:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 8

    mov     dword [rel n391], esi
    mov     qword [rel rects391], rdi
    test    esi, esi
    jz      .false

    mov     qword [rel area391], 0
    mov     dword [rel minx391], 0x7fffffff
    mov     dword [rel miny391], 0x7fffffff
    mov     dword [rel maxx391], 0
    mov     dword [rel maxy391], 0

    mov     edi, esi
    shl     edi, 5                  ; n * 4 * 8
    mov     edi, edi
    call    malloc wrt ..plt
    mov     qword [rel keys391], rax
    mov     r13, rax

    xor     ecx, ecx
.fill:
    cmp     ecx, dword [rel n391]
    jge     .sort
    mov     rax, qword [rel rects391]
    mov     rax, qword [rax + rcx*8]
    mov     r8d, dword [rax]        ; x1
    mov     r9d, dword [rax + 4]    ; y1
    mov     r10d, dword [rax + 8]   ; x2
    mov     r11d, dword [rax + 12]  ; y2

    ; area += (x2-x1)*(y2-y1)
    mov     eax, r10d
    sub     eax, r8d
    movsxd  rax, eax
    mov     edx, r11d
    sub     edx, r9d
    movsxd  rdx, edx
    imul    rax, rdx
    add     qword [rel area391], rax

    ; bbox
    cmp     r8d, dword [rel minx391]
    jge     .no_minx
    mov     dword [rel minx391], r8d
.no_minx:
    cmp     r9d, dword [rel miny391]
    jge     .no_miny
    mov     dword [rel miny391], r9d
.no_miny:
    cmp     r10d, dword [rel maxx391]
    jle     .no_maxx
    mov     dword [rel maxx391], r10d
.no_maxx:
    cmp     r11d, dword [rel maxy391]
    jle     .no_maxy
    mov     dword [rel maxy391], r11d
.no_maxy:

    ; 四个角点写入键
    mov     eax, ecx
    shl     eax, 5
    lea     rdi, [r13 + rax]
    mov     esi, r8d
    mov     edx, r9d
    call    make_key
    mov     qword [rdi], rax
    mov     esi, r8d
    mov     edx, r11d
    call    make_key
    mov     qword [rdi + 8], rax
    mov     esi, r10d
    mov     edx, r9d
    call    make_key
    mov     qword [rdi + 16], rax
    mov     esi, r10d
    mov     edx, r11d
    call    make_key
    mov     qword [rdi + 24], rax

    inc     ecx
    jmp     .fill

.sort:
    mov     rdi, qword [rel keys391]
    mov     esi, dword [rel n391]
    shl     esi, 2
    mov     edx, 8
    lea     rcx, [rel cmp391]
    call    qsort wrt ..plt

    ; 统计奇数度角点
    xor     r8d, r8d                 ; i
    xor     r9d, r9d                 ; oddCount
    mov     r10d, dword [rel n391]
    shl     r10d, 2
    mov     r13, qword [rel keys391]
.scan:
    cmp     r8d, r10d
    jge     .check
    mov     rax, qword [r13 + r8*8]
    mov     ecx, r8d
    xor     r11d, r11d
.run:
    cmp     ecx, r10d
    jge     .run_done
    cmp     qword [r13 + rcx*8], rax
    jne     .run_done
    inc     r11d
    inc     ecx
    jmp     .run
.run_done:
    test    r11d, 1
    jz      .scan_next
    cmp     r9d, 8
    jge     .odd_overflow
    lea     rdx, [rel odd391]
    mov     qword [rdx + r9*8], rax
    inc     r9d
    jmp     .scan_next
.odd_overflow:
    mov     dword [rel fail391], 1
.scan_next:
    mov     r8d, ecx
    jmp     .scan

.check:
    mov     dword [rel oddn391], r9d
    cmp     dword [rel fail391], 0
    jne     .false

    ; 面积校验
    mov     eax, dword [rel maxx391]
    sub     eax, dword [rel minx391]
    movsxd  rax, eax
    mov     edx, dword [rel maxy391]
    sub     edx, dword [rel miny391]
    movsxd  rdx, edx
    imul    rax, rdx
    cmp     rax, qword [rel area391]
    jne     .false

    cmp     r9d, 4
    jne     .false

    ; 四个外包角点必须各出现一次
    lea     rax, [rel cx391]
    mov     ecx, dword [rel minx391]
    mov     dword [rax], ecx
    mov     ecx, dword [rel maxx391]
    mov     dword [rax + 4], ecx
    mov     dword [rax + 8], ecx
    mov     ecx, dword [rel minx391]
    mov     dword [rax + 12], ecx
    lea     rax, [rel cy391]
    mov     ecx, dword [rel miny391]
    mov     dword [rax], ecx
    mov     dword [rax + 4], ecx
    mov     ecx, dword [rel maxy391]
    mov     dword [rax + 8], ecx
    mov     dword [rax + 12], ecx

    xor     r8d, r8d
.corner_loop:
    cmp     r8d, 4
    jge     .true
    lea     rax, [rel cx391]
    mov     esi, dword [rax + r8*4]
    lea     rax, [rel cy391]
    mov     edx, dword [rax + r8*4]
    call    make_key
    mov     r11, rax
    xor     r9d, r9d                 ; 计数
    xor     ecx, ecx
.corner_scan:
    cmp     ecx, dword [rel oddn391]
    jge     .corner_done
    lea     rdx, [rel odd391]
    cmp     qword [rdx + rcx*8], r11
    jne     .corner_next
    inc     r9d
.corner_next:
    inc     ecx
    jmp     .corner_scan
.corner_done:
    cmp     r9d, 1
    jne     .false
    inc     r8d
    jmp     .corner_loop

.true:
    mov     eax, 1
    jmp     .out
.false:
    xor     eax, eax
.out:
    add     rsp, 8
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

; esi = x, edx = y -> rax = key
make_key:
    mov     eax, esi
    shl     rax, 32
    mov     edx, edx
    or      rax, rdx
    ret

; 64 位无符号比较
cmp391:
    mov     rax, qword [rdi]
    mov     rdx, qword [rsi]
    cmp     rax, rdx
    jb      .less
    ja      .greater
    xor     eax, eax
    ret
.less:
    mov     eax, -1
    ret
.greater:
    mov     eax, 1
    ret

section .bss
rects391: resq 1
keys391:  resq 1
area391:  resq 1
odd391:   resq 8
oddn391:  resd 1
fail391:  resd 1
n391:     resd 1
minx391:  resd 1
miny391:  resd 1
maxx391:  resd 1
maxy391:  resd 1
cx391:    resd 4
cy391:    resd 4

section .note.GNU-stack noalloc noexec nowrite progbits