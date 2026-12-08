; LeetCode 3296. Minimum Number of Seconds to Make Mountain Height Zero
; long long minNumberOfSeconds(int mountainHeight, int *workerTimes,
;                              int workerTimesSize)
; 二分答案时间 T：工人 w 在 T 秒内最多贡献最大的 x 使
; w * x * (x+1) / 2 <= T，累加所有工人的贡献，若 >= 高度则可行。
;
; System V AMD64 ABI: edi = mountainHeight, rsi = workerTimes,
;                     edx = workerTimesSize, 返回值 rax

default rel

section .text

; 判断时间 edi 是否可行（r12d = H, r13 = workers, r14d = size）
check_time:
    mov     r8, rdi
    xor     r9d, r9d                ; 总贡献
    xor     r10d, r10d              ; 工人下标
.ck:
    cmp     r10d, r14d
    jge     .ck_false
    movsxd  rax, dword [r13 + r10*4]
    cmp     rax, r8
    jg      .ck_next                ; 一秒都不够
    xor     r11d, r11d              ; lo
    mov     ecx, r12d               ; hi = H
.bs_x:
    cmp     r11d, ecx
    jg      .bs_x_done
    lea     edi, [r11 + rcx]
    shr     edi, 1                  ; mid
    lea     esi, [rdi + 1]
    movsxd  rdi, edi
    movsxd  rsi, esi
    mov     rdx, rdi
    imul    rdx, rsi
    imul    rdx, rax
    shr     rdx, 1
    cmp     rdx, r8
    jg      .lower
    lea     r11d, [rdi + 1]
    jmp     .bs_x
.lower:
    lea     ecx, [rdi - 1]
    jmp     .bs_x
.bs_x_done:
    add     r9d, ecx                ; ecx = 最大可行 x
    cmp     r9d, r12d
    jge     .ck_true
.ck_next:
    inc     r10d
    jmp     .ck
.ck_true:
    mov     eax, 1
    ret
.ck_false:
    xor     eax, eax
    ret

global minNumberOfSeconds
minNumberOfSeconds:
    push    rbp
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15
    mov     r12d, edi               ; H
    mov     r13, rsi                ; workers
    mov     r14d, edx               ; size

    ; hi = maxWorker * H * (H+1) / 2
    mov     eax, r12d
    mov     ecx, eax
    inc     ecx
    imul    rax, rcx
    shr     rax, 1
    mov     rbp, rax
    xor     ecx, ecx
    xor     edx, edx
.maxw:
    cmp     ecx, r14d
    jge     .maxw_done
    mov     eax, dword [r13 + rcx*4]
    cmp     eax, edx
    jle     .mw_next
    mov     edx, eax
.mw_next:
    inc     ecx
    jmp     .maxw
.maxw_done:
    movsxd  rdx, edx
    imul    rbp, rdx
    mov     r15, rbp                ; hi
    xor     ebx, ebx                ; lo
.bs:
    cmp     rbx, r15
    jge     .ans
    lea     rbp, [rbx + r15]
    shr     rbp, 1                  ; mid
    mov     rdi, rbp
    call    check_time
    test    eax, eax
    jz      .nf
    mov     r15, rbp
    jmp     .bs
.nf:
    lea     rbx, [rbp + 1]
    jmp     .bs
.ans:
    mov     rax, rbx
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    pop     rbp
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
