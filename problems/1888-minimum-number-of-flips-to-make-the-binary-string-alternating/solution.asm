; LeetCode 1888. Minimum Number of Flips to Make the Binary String Alternating
; int minFlips(char *s)
; 允许任意次旋转，因此枚举长度为 n 的每个循环窗口。固定一种交替模式，
; 用滑动窗口维护窗口内的错位数；另一种模式只需 n - 错位数。
; 每个窗口取两者较小值，再对所有旋转取最小。
;
; System V AMD64 ABI: rdi = s, 返回值 eax

default rel

section .bss
mf_double:
    resb 200005

section .text
global minFlips
minFlips:
    lea     r8, [rel mf_double]

    xor     ecx, ecx                ; n
.copy:
    mov     al, byte [rdi + rcx]
    mov     byte [r8 + rcx], al
    test    al, al
    jz      .copied
    inc     ecx
    jmp     .copy
.copied:
    test    ecx, ecx
    jz      .zero

    ; 复制第二份，便于访问循环窗口
    lea     r9, [r8 + rcx]
    xor     edx, edx
.dup:
    cmp     edx, ecx
    jge     .dup_done
    mov     al, byte [r8 + rdx]
    mov     byte [r9 + rdx], al
    inc     edx
    jmp     .dup
.dup_done:

    ; 初始窗口 [0, n-1] 的错位数（模式：偶数位 0，奇数位 1）
    xor     r9d, r9d
    xor     edx, edx
.init:
    cmp     edx, ecx
    jge     .init_done
    mov     al, byte [r8 + rdx]
    mov     r10b, '0'
    test    edx, 1
    jz      .init_cmp
    mov     r10b, '1'
.init_cmp:
    cmp     al, r10b
    je      .init_next
    inc     r9d
.init_next:
    inc     edx
    jmp     .init
.init_done:
    mov     eax, ecx
    sub     eax, r9d
    cmp     r9d, eax
    jle     .best_zero
    mov     r11d, eax
    jmp     .slide_setup
.best_zero:
    mov     r11d, r9d

.slide_setup:
    mov     edx, 1                  ; 窗口起点 j
.slide:
    cmp     edx, ecx
    jge     .done

    ; 移除下标 j-1
    mov     eax, edx
    dec     eax
    mov     r10b, byte [r8 + rax]
    mov     esi, '0'
    test    eax, 1
    jz      .rm_cmp
    mov     esi, '1'
.rm_cmp:
    cmp     r10b, sil
    je      .rm_ok
    dec     r9d
.rm_ok:

    ; 加入下标 j + n - 1
    mov     eax, edx
    add     eax, ecx
    dec     eax
    mov     r10b, byte [r8 + rax]
    mov     esi, '0'
    test    eax, 1
    jz      .add_cmp
    mov     esi, '1'
.add_cmp:
    cmp     r10b, sil
    je      .add_ok
    inc     r9d
.add_ok:

    mov     eax, ecx
    sub     eax, r9d                ; n - 错位数
    cmp     r9d, eax
    jle     .cur_zero
    cmp     eax, r11d
    jge     .next
    mov     r11d, eax
    jmp     .next
.cur_zero:
    cmp     r9d, r11d
    jge     .next
    mov     r11d, r9d
.next:
    inc     edx
    jmp     .slide

.done:
    mov     eax, r11d
    ret
.zero:
    xor     eax, eax
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
