; 920. Number of Music Playlists
; int numMusicPlaylists(int n, int goal, int k)
; dp[j] = 长度为当前步数、含 j 首不同歌的播放列表数；倒序更新 dp[j] = dp[j]*(j-k) + dp[j-1]*(n-j+1)。
default rel
section .bss
align 32
dp920: resq 101
section .text
global numMusicPlaylists
numMusicPlaylists:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    mov     r12d, edi
    mov     r13d, esi
    mov     r14d, edx
    lea     rbx, [rel dp920]
    mov     ecx, 101
    xor     eax, eax
.z:
    mov     [rbx + rcx*8 - 8], rax
    dec     ecx
    jnz     .z
    mov     qword [rbx], 1
    mov     r15d, 1
.il:
    cmp     r15d, r13d
    jg      .ild
    mov     r9d, r15d
    cmp     r9d, r12d
    jle     .jm
    mov     r9d, r12d
.jm:
.jl:
    test    r9d, r9d
    jle     .jld
    xor     r10d, r10d
    mov     eax, r9d
    sub     eax, r14d
    jle     .sk
    movsxd  rax, eax
    mov     r10, [rbx + r9*8]
    imul    r10, rax
.sk:
    mov     eax, r12d
    sub     eax, r9d
    inc     eax
    movsxd  rax, eax
    mov     r11, [rbx + r9*8 - 8]
    imul    r11, rax
    add     r10, r11
    mov     rax, r10
    xor     edx, edx
    mov     rcx, 1000000007
    div     rcx
    mov     [rbx + r9*8], rdx
    dec     r9d
    jmp     .jl
.jld:
    mov     qword [rbx], 0
    inc     r15d
    jmp     .il
.ild:
    mov     rax, [rbx + r12*8]
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret
section .note.GNU-stack noalloc noexec nowrite progbits