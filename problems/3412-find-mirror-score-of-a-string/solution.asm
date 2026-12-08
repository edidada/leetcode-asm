; LeetCode 3412. Find Mirror Score of a String
; long long calculateScore(char *s)
; 从左到右扫描，每个字母维护一个“未被使用位置”的栈。
; 遇到 s[i] 时，若它的镜像字母（'a'+'z'-c）栈非空，就弹出最近的 j，
; 得分加上 i - j；否则把 i 压入当前字母的栈。
; 栈用「单链表」实现：top[26] 记录栈顶位置，prev[i] 记录同字母的下一个位置。
;
; System V AMD64 ABI: rdi = s

default rel

section .bss
align 4
fs_top:
    resd 26
fs_prev:
    resd 100005

section .text
global calculateScore
calculateScore:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15
    mov     r15, rdi                    ; s
    xor     eax, eax
.slen:
    cmp     byte [r15 + rax], 0
    je      .slen_done
    inc     eax
    jmp     .slen
.slen_done:
    mov     r12d, eax                   ; n
    lea     r8, [rel fs_top]
    xor     ecx, ecx
.ct:
    cmp     ecx, 26
    jge     .ct_done
    mov     dword [r8 + rcx * 4], -1
    inc     ecx
    jmp     .ct
.ct_done:
    lea     r9, [rel fs_prev]
    xor     ecx, ecx
.cp:
    cmp     ecx, r12d
    jge     .cp_done
    mov     dword [r9 + rcx * 4], 0
    inc     ecx
    jmp     .cp
.cp_done:
    xor     r13, r13                    ; 得分
    xor     ebx, ebx                    ; i
.loop:
    cmp     ebx, r12d
    jge     .done
    movzx   eax, byte [r15 + rbx]
    mov     r10d, eax
    sub     r10d, 'a'                   ; 当前字母下标
    mov     r11d, 'z'
    sub     r11d, eax                   ; 镜像字母下标
    mov     ecx, dword [r8 + r11 * 4]
    test    ecx, ecx
    js      .push
    mov     eax, ebx
    sub     eax, ecx
    movsxd  rax, eax
    add     r13, rax
    mov     edx, dword [r9 + rcx * 4]
    mov     dword [r8 + r11 * 4], edx
    jmp     .next
.push:
    mov     dword [r9 + rbx * 4], ecx
    mov     dword [r8 + r10 * 4], ebx
.next:
    inc     ebx
    jmp     .loop
.done:
    mov     rax, r13
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
