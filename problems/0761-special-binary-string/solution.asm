; LeetCode 761. Special Binary String
; char* makeLargestSpecial(char* s)
;
; 递归：把 s 拆成若干个连续的"特殊子串"（1 的个数 ≥ 0 的个数，且最终平衡）。
; 每个子串内部递归求解，外层包成 "1" + inner + "0"，再把所有块按字典序降序拼接。

default rel
%define ARENA 65536

section .bss
align 8
g_ap:    resq 1
g_arena: resb ARENA

section .text
global makeLargestSpecial
makeLargestSpecial:
    push    rbx
    push    r12
    mov     r12, rdi
    mov     qword [rel g_ap], 0
    xor     ecx, ecx
.len:
    cmp     byte [r12 + rcx], 0
    je      .got
    inc     ecx
    jmp     .len
.got:
    mov     rsi, rcx
    mov     rdi, r12
    call    build
    pop     r12
    pop     rbx
    ret

; alloc(edi = bytes) -> rax
alloc:
    mov     ecx, edi
    add     ecx, 8
    lea     rdx, [rel g_arena]
    mov     rax, [rel g_ap]
    add     rdx, rax
    movsxd  rcx, ecx
    add     rax, rcx
    mov     [rel g_ap], rax
    mov     rax, rdx
    ret

; scmp(rdi=a, rsi=b) -> eax = 1/0/-1
scmp:
.loop:
    mov     al, [rdi]
    mov     dl, [rsi]
    cmp     al, dl
    ja      .gt
    jb      .lt
    test    al, al
    jz      .eq
    inc     rdi
    inc     rsi
    jmp     .loop
.gt:
    mov     eax, 1
    ret
.lt:
    mov     eax, -1
    ret
.eq:
    xor     eax, eax
    ret

; build(rdi = s, esi = len) -> rax = 新串
build:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 280

    mov     r12, rdi
    mov     r13d, esi
    lea     edi, [r13d + 1]
    call    alloc
    mov     r14, rax                ; 输出缓冲
    xor     r15d, r15d              ; 块数
    xor     ebx, ebx                ; 当前块起点
    xor     ebp, ebp                ; 括号平衡
    mov     dword [rsp + 256], 0    ; i

.scan:
    mov     ecx, [rsp + 256]
    cmp     ecx, r13d
    jge     .parts_done
    movsxd  rax, ecx
    cmp     byte [r12 + rax], '1'
    jne     .z
    inc     ebp
    jmp     .chk
.z:
    dec     ebp
.chk:
    test    ebp, ebp
    jnz     .scan_next
    mov     esi, ecx
    sub     esi, ebx
    inc     esi                     ; 块长度
    movsxd  rdi, ebx
    add     rdi, r12
    call    part
    movsxd  rcx, r15d
    mov     [rsp + rcx*8], rax
    inc     r15d
    mov     ebx, [rsp + 256]
    inc     ebx
.scan_next:
    inc     dword [rsp + 256]
    jmp     .scan

.parts_done:
    ; 块按字典序降序插入排序
    mov     ecx, 1
.si:
    cmp     ecx, r15d
    jge     .sd
    movsxd  rax, ecx
    mov     rdx, [rsp + rax*8]      ; key
    mov     edi, ecx
.sj:
    test    edi, edi
    jle     .place
    movsxd  rax, edi
    mov     rbp, [rsp + rax*8 - 8]  ; prev
    push    rcx
    push    rdx
    push    rdi
    sub     rsp, 8
    mov     rdi, rbp
    mov     rsi, rdx
    call    scmp
    add     rsp, 8
    pop     rdi
    pop     rdx
    pop     rcx
    test    eax, eax
    jge     .place
    movsxd  rax, edi
    mov     [rsp + rax*8], rbp
    dec     edi
    jmp     .sj
.place:
    movsxd  rax, edi
    mov     [rsp + rax*8], rdx
    inc     ecx
    jmp     .si

.sd:
    mov     rdi, r14
    xor     ecx, ecx
.cat:
    cmp     ecx, r15d
    jge     .cat_done
    movsxd  rax, ecx
    mov     rsi, [rsp + rax*8]
.cpy:
    mov     al, [rsi]
    test    al, al
    jz      .cat_next
    mov     [rdi], al
    inc     rdi
    inc     rsi
    jmp     .cpy
.cat_next:
    inc     ecx
    jmp     .cat
.cat_done:
    mov     byte [rdi], 0
    mov     rax, r14

    add     rsp, 280
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

; part(rdi = 起点, esi = 总长) -> rax = "1" + build(内部) + "0"
part:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 8

    mov     r12, rdi
    mov     r13d, esi
    lea     edi, [r13d + 1]
    call    alloc
    mov     r14, rax
    mov     byte [r14], '1'

    lea     rdi, [r12 + 1]
    lea     esi, [r13d - 2]
    call    build

    mov     rsi, rax
    lea     rdi, [r14 + 1]
    mov     ecx, r13d
    sub     ecx, 2
.pcpy:
    test    ecx, ecx
    jle     .pcpy_done
    mov     al, [rsi]
    mov     [rdi], al
    inc     rsi
    inc     rdi
    dec     ecx
    jmp     .pcpy
.pcpy_done:
    mov     byte [rdi], '0'
    mov     byte [rdi + 1], 0
    mov     rax, r14

    add     rsp, 8
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits