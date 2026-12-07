; LeetCode 2301. Match Substring After Replacement
; bool matchReplacement(char *s, char *sub, char ***mappings,
;                       int mappingsSize, int *mappingsColSize)
; 建立字符替换表：mappings 中的 [old, new] 表示 sub 中的 old 可以匹配 s 中的 new。
; 然后枚举 s 的每个起点，逐字符检查。
;
; System V AMD64 ABI: rdi = s, rsi = sub, rdx = mappings,
;                     ecx = mappingsSize, r8 = mappingsColSize

default rel

section .bss
align 1
mr_map: resb 256 * 256

section .text
global matchReplacement
matchReplacement:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    mov     r12, rdi
    mov     r13, rsi
    mov     r14, rdx
    mov     r15d, ecx

    lea     rdi, [rel mr_map]
    xor     eax, eax
    mov     ecx, 8192
    rep stosq

    xor     ecx, ecx
.build:
    cmp     ecx, r15d
    jge     .build_done
    mov     rax, qword [r14 + rcx*8] ; mapping = {old, new}
    mov     r9, qword [rax]
    movzx   edi, byte [r9]           ; old
    mov     r9, qword [rax + 8]
    movzx   esi, byte [r9]           ; new
    shl     edi, 8
    add     edi, esi
    lea     r8, [rel mr_map]
    mov     byte [r8 + rdi], 1
    inc     ecx
    jmp     .build
.build_done:
    lea     r8, [rel mr_map]

    ; 计算两个字符串长度
    xor     ebx, ebx
.len_s:
    cmp     byte [r12 + rbx], 0
    je      .len_s_done
    inc     rbx
    jmp     .len_s
.len_s_done:
    xor     ebp, ebp
.len_sub:
    cmp     byte [r13 + rbp], 0
    je      .len_sub_done
    inc     rbp
    jmp     .len_sub
.len_sub_done:
    cmp     rbp, rbx
    jg      .bad
    mov     r10, rbx
    sub     r10, rbp                 ; 最后一个起点

    xor     r9, r9                   ; start
.start:
    cmp     r9, r10
    jg      .bad
    xor     ecx, ecx                 ; j
.match:
    cmp     rcx, rbp
    jge     .good
    lea     rax, [r9 + rcx]
    movzx   edx, byte [r12 + rax]    ; s[start+j]
    movzx   edi, byte [r13 + rcx]    ; sub[j]
    cmp     edx, edi
    je      .next_char
    shl     edi, 8
    add     edi, edx                 ; sub 字符在前，s 字符在后
    cmp     byte [r8 + rdi], 0
    je      .next_start
.next_char:
    inc     rcx
    jmp     .match
.next_start:
    inc     r9
    jmp     .start

.good:
    mov     eax, 1
    jmp     .done
.bad:
    xor     eax, eax
.done:
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
