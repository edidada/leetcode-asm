; LeetCode 3208. Alternating Groups II
; int numberOfAlternatingGroups(int *colors, int colorsSize, int k)
; 把数组复制成 2n，然后在长度为 k 的窗口上滑动，
; 统计窗口内相邻元素不相等的对数（坏对数），坏对数为 0 时该起点合法。

default rel

section .bss
align 8
ag_buf:
    resd 200000

section .text
global numberOfAlternatingGroups
numberOfAlternatingGroups:
    test    esi, esi
    jle     .zero
    cmp     edx, 1
    jle     .all
    push    rbx
    push    r12
    push    r13

    mov     r12d, esi               ; n
    mov     r13d, edx               ; k
    lea     rbx, [rel ag_buf]

    ; 清空 2n 个元素
    mov     edx, r12d
    add     edx, edx
    xor     ecx, ecx
.clear:
    cmp     ecx, edx
    jge     .copy_init
    mov     dword [rbx + rcx * 4], 0
    inc     ecx
    jmp     .clear
.copy_init:
    lea     r8, [rbx + r12 * 4]
    xor     ecx, ecx
.copy:
    cmp     ecx, r12d
    jge     .init
    mov     eax, dword [rdi + rcx * 4]
    mov     dword [rbx + rcx * 4], eax
    mov     dword [r8 + rcx * 4], eax
    inc     ecx
    jmp     .copy
.init:
    ; 初始窗口 [0, k-1] 的坏对数
    xor     r9d, r9d
    xor     ecx, ecx
    mov     r10d, r13d
    dec     r10d                    ; k-1 个相邻对
.init_loop:
    cmp     ecx, r10d
    jge     .count_init
    mov     eax, dword [rbx + rcx * 4]
    cmp     eax, dword [rbx + rcx * 4 + 4]
    jne     .init_next
    inc     r9d
.init_next:
    inc     ecx
    jmp     .init_loop
.count_init:
    xor     r11d, r11d              ; 答案
    test    r9d, r9d
    jnz     .slide_init
    mov     r11d, 1
.slide_init:
    mov     ecx, 1                  ; 起点 i
.slide:
    cmp     ecx, r12d
    jge     .done
    ; 移除相邻对 (i-1, i)
    mov     eax, dword [rbx + rcx * 4 - 4]
    cmp     eax, dword [rbx + rcx * 4]
    jne     .no_remove
    dec     r9d
.no_remove:
    ; 加入相邻对 (i+k-2, i+k-1)
    mov     edx, ecx
    add     edx, r13d
    sub     edx, 2
    mov     eax, dword [rbx + rdx * 4]
    cmp     eax, dword [rbx + rdx * 4 + 4]
    jne     .no_add
    inc     r9d
.no_add:
    test    r9d, r9d
    jnz     .next
    inc     r11d
.next:
    inc     ecx
    jmp     .slide
.done:
    mov     eax, r11d
    pop     r13
    pop     r12
    pop     rbx
    ret
.all:
    mov     eax, esi
    ret
.zero:
    xor     eax, eax
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
