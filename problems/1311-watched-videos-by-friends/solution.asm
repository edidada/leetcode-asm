; LeetCode 1311. Get Watched Videos by Your Friends
; char*** watchedVideosByFriends(char*** watchedVideos, int n, int* watchedVideosColSize,
;                                int** friends, int friendsSize, int* friendsColSize,
;                                int id, int level, int* returnSize)
;
; BFS 求出每个人到 id 的距离，取距离为 level 的人，汇总他们看过的视频，
; 按 (观看次数升序, 视频名升序) 排序后输出。

section .bss
align 16
dist11: resd 200
q11:    resd 200
names11: resq 10000
cnt11:  resd 10000

section .text
global watchedVideosByFriends
watchedVideosByFriends:
    push    rbp
    mov     rbp, rsp
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 64

    mov     [rsp+24], rdi             ; watchedVideos
    mov     [rsp+40], esi             ; n
    mov     [rsp+32], rdx             ; watchedVideosColSize
    mov     r14, rcx                  ; friends
    mov     r15, r9                   ; friendsColSize
    mov     eax, [rbp+16]
    mov     [rsp+8], eax              ; id
    mov     eax, [rbp+24]
    mov     [rsp+12], eax             ; level
    mov     rax, [rbp+32]
    mov     [rsp+16], rax             ; returnSize

    lea     rdi, [rel dist11]
    mov     ecx, 200
    mov     eax, -1
    rep stosd

    ; ---- BFS ----
    lea     r8, [rel dist11]
    lea     r9, [rel q11]
    mov     eax, [rsp+8]
    movsxd  rbx, eax
    mov     dword [r8 + rbx*4], 0
    mov     [r9], eax
    xor     r10d, r10d                ; head
    mov     r11d, 1                   ; tail
.bfs:
    cmp     r10d, r11d
    jge     .bfd
    movsxd  rbx, dword [r9 + r10*4]
    inc     r10d
    mov     ecx, [r8 + rbx*4]
    mov     rdx, [r14 + rbx*8]
    mov     esi, [r15 + rbx*4]
    xor     edi, edi
.fn:
    cmp     edi, esi
    jge     .bfs
    mov     eax, [rdx + rdi*4]
    movsxd  rax, eax
    cmp     dword [r8 + rax*4], -1
    jne     .fnn
    lea     ebx, [ecx + 1]
    mov     [r8 + rax*4], ebx
    mov     [r9 + r11*4], eax
    inc     r11d
.fnn:
    inc     edi
    jmp     .fn

    ; ---- 汇总 level 层好友的视频 ----
.bfd:
    mov     dword [rsp+48], 0         ; m = 去重后的视频数
    xor     ebx, ebx                  ; v
.cv:
    cmp     ebx, [rsp+40]
    jge     .cvd
    lea     r8, [rel dist11]
    mov     eax, [r8 + rbx*4]
    cmp     eax, [rsp+12]
    jne     .cvn
    mov     rdx, [rsp+24]
    mov     rdx, [rdx + rbx*8]        ; 该人的视频数组
    mov     rsi, [rsp+32]
    mov     esi, [rsi + rbx*4]        ; 视频数
    xor     edi, edi
.ck:
    cmp     edi, esi
    jge     .cvn
    mov     rcx, [rdx + rdi*8]        ; 视频名
    xor     r9d, r9d
.se:
    cmp     r9d, [rsp+48]
    jge     .snew
    lea     r10, [rel names11]
    mov     r10, [r10 + r9*8]
    xor     r11d, r11d
.cmpb:
    mov     al, [rcx + r11]
    cmp     al, [r10 + r11]
    jne     .snext
    test    al, al
    jz      .seq
    inc     r11
    jmp     .cmpb
.seq:
    lea     rax, [rel cnt11]
    inc     dword [rax + r9*4]
    jmp     .ckn
.snew:
    movsxd  rax, dword [rsp+48]
    lea     r10, [rel names11]
    mov     [r10 + rax*8], rcx
    lea     r10, [rel cnt11]
    mov     dword [r10 + rax*4], 1
    inc     eax
    mov     [rsp+48], eax
    jmp     .ckn
.snext:
    inc     r9d
    jmp     .se
.ckn:
    inc     edi
    jmp     .ck
.cvn:
    inc     ebx
    jmp     .cv

    ; ---- 按 (次数, 名称) 插入排序 ----
.cvd:
    mov     ecx, 1
.s1:
    cmp     ecx, [rsp+48]
    jge     .sdone
    lea     rax, [rel names11]
    mov     r8, [rax + rcx*8]
    lea     rax, [rel cnt11]
    mov     r9d, [rax + rcx*4]
    mov     edx, ecx
    dec     edx
.s2:
    test    edx, edx
    js      .s3
    lea     rax, [rel cnt11]
    mov     r10d, [rax + rdx*4]
    cmp     r10d, r9d
    jg      .shift
    jl      .s3
    lea     rax, [rel names11]
    mov     r11, [rax + rdx*8]
    xor     esi, esi
.cmps:
    mov     al, [r11 + rsi]
    cmp     al, [r8 + rsi]
    ja      .shift
    jb      .s3
    test    al, al
    jz      .s3
    inc     rsi
    jmp     .cmps
.shift:
    lea     rax, [rel names11]
    mov     r11, [rax + rdx*8]
    mov     [rax + rdx*8 + 8], r11
    lea     rax, [rel cnt11]
    mov     r10d, [rax + rdx*4]
    mov     [rax + rdx*4 + 4], r10d
    dec     edx
    jmp     .s2
.s3:
    movsxd  rdx, edx
    lea     rax, [rel names11]
    mov     [rax + rdx*8 + 8], r8
    lea     rax, [rel cnt11]
    mov     [rax + rdx*4 + 4], r9d
    inc     ecx
    jmp     .s1

.sdone:
    mov     rcx, [rsp+16]
    mov     eax, [rsp+48]
    mov     [rcx], eax
    lea     rax, [rel names11]
    add     rsp, 64
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    pop     rbp
    ret

section .note.GNU-stack noalloc noexec nowrite progbits