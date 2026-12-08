; LeetCode 3365. Rearrange K Substrings to Form Target String
; bool isPossibleToRearrange(char *s, char *t, int k)
; s 和 t 都被切成 k 个长度相同的块。能重排 s 的块得到 t，当且仅当两块
; 多重集合相同。把块下标排序（按块内容比较）后逐块比较即可。
;
; System V AMD64 ABI: rdi = s, rsi = t, edx = k

default rel

section .bss
align 4
rs_sidx:
    resd 100000
rs_tidx:
    resd 100000

section .text
global isPossibleToRearrange
isPossibleToRearrange:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 16

    mov     r12, rdi                ; s
    mov     r13, rsi                ; t
    mov     r14d, edx               ; k

    ; 求 s 的长度
    mov     r15, r12
.strlen:
    cmp     byte [r15], 0
    je      .len_done
    inc     r15
    jmp     .strlen
.len_done:
    sub     r15, r12                ; n
    mov     eax, r15d
    xor     edx, edx
    div     r14d
    mov     ebp, eax                ; len = n / k

    lea     rbx, [rel rs_sidx]
    lea     r10, [rel rs_tidx]
    xor     ecx, ecx
.init:
    cmp     ecx, r14d
    jge     .init_done
    mov     dword [rbx + rcx*4], ecx
    mov     dword [r10 + rcx*4], ecx
    inc     ecx
    jmp     .init
.init_done:

    ; 分别排序两边的块下标
    mov     rdi, r12
    mov     esi, ebp
    mov     rdx, rbx
    mov     ecx, r14d
    call    sort_idx

    lea     r10, [rel rs_tidx]
    mov     rdi, r13
    mov     esi, ebp
    mov     rdx, r10
    mov     ecx, r14d
    call    sort_idx

    lea     rbx, [rel rs_sidx]
    lea     r10, [rel rs_tidx]
    xor     ecx, ecx
.compare:
    cmp     ecx, r14d
    jge     .ok
    mov     eax, dword [rbx + rcx*4]
    imul    eax, ebp
    lea     rsi, [r12 + rax]
    mov     eax, dword [r10 + rcx*4]
    imul    eax, ebp
    lea     rdi, [r13 + rax]
    xor     edx, edx
.byte_loop:
    cmp     edx, ebp
    jge     .block_ok
    mov     al, byte [rsi + rdx]
    cmp     al, byte [rdi + rdx]
    jne     .bad
    inc     edx
    jmp     .byte_loop
.block_ok:
    inc     ecx
    jmp     .compare
.ok:
    mov     eax, 1
    jmp     .ret
.bad:
    xor     eax, eax
.ret:
    add     rsp, 16
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

; int blkcmp(char *base, int len, int i, int j)
; 比较 base[i*len ..] 与 base[j*len ..]
blkcmp:
    movsxd  r8, edx
    imul    r8, rsi
    lea     r9, [rdi + r8]
    movsxd  r8, ecx
    imul    r8, rsi
    lea     r10, [rdi + r8]
    xor     r8d, r8d
.loop:
    cmp     r8, rsi
    jge     .equal
    movzx   eax, byte [r9 + r8]
    movzx   r11d, byte [r10 + r8]
    sub     eax, r11d
    jnz     .done
    inc     r8
    jmp     .loop
.equal:
    xor     eax, eax
.done:
    ret

; void blk_sift(char *base, int len, int *arr, int start, int end)
; end 为开区间；按块内容建立大顶堆
blk_sift:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 16

    mov     r12, rdi                ; base
    mov     r13d, esi               ; len
    mov     r14, rdx                ; arr
    mov     ebp, r8d                ; end
    mov     r15d, ecx               ; root pos
    mov     ebx, dword [r14 + r15*4] ; root block index

.loop:
    lea     eax, [r15 + r15 + 1]
    cmp     eax, ebp
    jge     .place
    mov     dword [rsp], eax        ; left pos
    lea     eax, [rax + 1]
    cmp     eax, ebp
    jge     .best_left

    ; 两个孩子都存在，选较大的一个
    mov     edx, dword [r14 + rax*4]  ; 右孩子块号
    mov     edi, dword [rsp]
    mov     ecx, dword [r14 + rdi*4]  ; 左孩子块号
    mov     rdi, r12
    mov     rsi, r13
    call    blkcmp
    test    eax, eax
    jle     .best_left
    mov     eax, dword [rsp]
    inc     eax
    mov     dword [rsp + 4], eax
    jmp     .compare_root

.best_left:
    mov     eax, dword [rsp]
    mov     dword [rsp + 4], eax

.compare_root:
    mov     eax, dword [rsp + 4]
    mov     edx, dword [r14 + rax*4]  ; 较大孩子块号
    mov     ecx, ebx                  ; 根块号
    mov     rdi, r12
    mov     rsi, r13
    call    blkcmp
    test    eax, eax
    jle     .place

    mov     eax, dword [rsp + 4]
    mov     edx, dword [r14 + rax*4]
    mov     dword [r14 + r15*4], edx
    mov     r15d, eax
    jmp     .loop

.place:
    mov     dword [r14 + r15*4], ebx
    add     rsp, 16
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

; void sort_idx(char *base, int len, int *arr, int count)
sort_idx:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15

    mov     r12, rdi                ; base
    mov     r13d, esi               ; len
    mov     r14, rdx                ; arr
    mov     r15d, ecx               ; count
    cmp     r15d, 2
    jl      .ret

    mov     ebx, r15d
    shr     ebx, 1
    dec     ebx
.build:
    cmp     ebx, 0
    jl      .build_done
    mov     rdi, r12
    mov     esi, r13d
    mov     rdx, r14
    mov     ecx, ebx
    mov     r8d, r15d
    call    blk_sift
    dec     ebx
    jmp     .build
.build_done:

    mov     ebx, r15d
    dec     ebx
.extract:
    cmp     ebx, 0
    jle     .ret
    mov     eax, dword [r14]
    mov     ecx, dword [r14 + rbx*4]
    mov     dword [r14], ecx
    mov     dword [r14 + rbx*4], eax

    mov     rdi, r12
    mov     esi, r13d
    mov     rdx, r14
    xor     ecx, ecx
    mov     r8d, ebx
    call    blk_sift
    dec     ebx
    jmp     .extract
.ret:
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
