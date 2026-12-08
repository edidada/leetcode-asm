; LeetCode 3394. Check if Grid can be Cut into Sections
; bool checkValidCuts(int n, int **rectangles, int rectanglesSize,
;                     int *rectanglesColSize)
; 分别把矩形的 x 区间 [x1, x2]、y 区间 [y1, y2] 按起点排序，
; 再看合并后的不相交区间组是否达到 3 组（区间首尾相接也算可以切开）。
;
; System V AMD64 ABI: edi = n, rsi = rectangles, edx = rectanglesSize,
;                     rcx = rectanglesColSize

default rel

section .bss
align 8
cc_kx:
    resq 100005
cc_ky:
    resq 100005

section .text
global checkValidCuts
checkValidCuts:
    push    rbx
    push    r12
    push    r13
    mov     r12d, edx                   ; n = rectanglesSize
    mov     r13, rsi                    ; rectangles
    xor     ebx, ebx
.build:
    cmp     ebx, r12d
    jge     .built
    mov     rax, qword [r13 + rbx * 8]
    mov     ecx, dword [rax]            ; x1
    mov     edx, dword [rax + 8]        ; x2
    mov     r8, rcx
    shl     r8, 32
    or      r8, rdx
    lea     r9, [rel cc_kx]
    mov     qword [r9 + rbx * 8], r8
    mov     ecx, dword [rax + 4]        ; y1
    mov     edx, dword [rax + 12]       ; y2
    mov     r8, rcx
    shl     r8, 32
    or      r8, rdx
    lea     r9, [rel cc_ky]
    mov     qword [r9 + rbx * 8], r8
    inc     ebx
    jmp     .build
.built:
    lea     rdi, [rel cc_kx]
    mov     esi, r12d
    call    hs64
    lea     rdi, [rel cc_kx]
    mov     esi, r12d
    call    count_groups
    cmp     eax, 3
    jge     .yes
    lea     rdi, [rel cc_ky]
    mov     esi, r12d
    call    hs64
    lea     rdi, [rel cc_ky]
    mov     esi, r12d
    call    count_groups
    cmp     eax, 3
    jge     .yes
    xor     eax, eax
    jmp     .out
.yes:
    mov     eax, 1
.out:
    pop     r13
    pop     r12
    pop     rbx
    ret

; eax = 合并后不相交区间的组数；rdi = 键数组（(start << 32) | end），esi = n
count_groups:
    xor     eax, eax
    mov     r8, -1                      ; cur_end
    xor     ecx, ecx
.loop:
    cmp     ecx, esi
    jge     .ret
    mov     r9, qword [rdi + rcx * 8]
    mov     r10, r9
    shr     r10, 32                     ; start
    mov     r11d, r9d                   ; end
    cmp     r10, r8
    jl      .same
    inc     eax
    mov     r8, r11
    jmp     .next
.same:
    cmp     r11, r8
    jle     .next
    mov     r8, r11
.next:
    inc     ecx
    jmp     .loop
.ret:
    ret

; hs64: 升序堆排序，rdi = qword 数组，esi = 元素个数
hs64:
    push    rbx
    mov     r11d, esi
    cmp     r11d, 2
    jl      .hdone
    mov     ebx, r11d
    sar     ebx, 1
    dec     ebx
.hbuild:
    js      .hext_start
    mov     r9d, ebx
    mov     r10d, r11d
    call    hs64_sift
    dec     ebx
    jmp     .hbuild
.hext_start:
    mov     ebx, r11d
    dec     ebx
.hext:
    test    ebx, ebx
    jle     .hdone
    mov     rax, qword [rdi]
    mov     rcx, qword [rdi + rbx * 8]
    mov     qword [rdi], rcx
    mov     qword [rdi + rbx * 8], rax
    xor     r9d, r9d
    mov     r10d, ebx
    call    hs64_sift
    dec     ebx
    jmp     .hext
.hdone:
    pop     rbx
    ret

; rdi = 数组，r9d = 下沉起点，r10d = 堆大小
hs64_sift:
.sloop:
    lea     eax, [r9 + r9 + 1]
    cmp     eax, r10d
    jge     .sret
    lea     edx, [rax + 1]
    cmp     edx, r10d
    jge     .schild
    mov     rcx, qword [rdi + rax * 8]
    mov     rsi, qword [rdi + rdx * 8]
    cmp     rsi, rcx
    jle     .schild
    mov     eax, edx
.schild:
    mov     rcx, qword [rdi + rax * 8]
    mov     rdx, qword [rdi + r9 * 8]
    cmp     rcx, rdx
    jle     .sret
    mov     qword [rdi + r9 * 8], rcx
    mov     qword [rdi + rax * 8], rdx
    mov     r9d, eax
    jmp     .sloop
.sret:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
