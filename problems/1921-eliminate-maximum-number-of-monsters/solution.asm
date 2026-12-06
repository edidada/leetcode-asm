; LeetCode 1921. Eliminate Maximum Number of Monsters
; int eliminateMaximum(int *dist, int distSize, int *speed, int speedSize)
; 每只怪到达城市的时间为 ceil(dist / speed)。排序后第 i 只怪最迟要在
; 第 i 分钟被消灭，若 arrival[i] <= i 则来不及，返回 i。
;
; System V AMD64 ABI: rdi = dist, esi = distSize, rdx = speed, ecx = speedSize

default rel

section .text
global eliminateMaximum
eliminateMaximum:
    push    rbx
    push    r12
    push    r13

    mov     rbx, rdi                ; dist（原地改为到达时间）
    mov     r12d, esi               ; n
    mov     r13, rdx                ; speed
    cmp     r12d, 1
    jl      .zero

    ; arrival[i] = ceil(dist[i] / speed[i])
    xor     ecx, ecx
.calc:
    cmp     ecx, r12d
    jge     .sort
    mov     eax, dword [rbx + rcx*4]
    mov     edx, dword [r13 + rcx*4]
    add     eax, edx
    dec     eax
    xor     edx, edx
    mov     r8d, dword [r13 + rcx*4]
    div     r8d
    mov     dword [rbx + rcx*4], eax
    inc     ecx
    jmp     .calc

.sort:
    ; 堆排序（升序）
    cmp     r12d, 2
    jl      .scan_start
    mov     r13d, r12d
    shr     r13d, 1
    dec     r13d
.build:
    cmp     r13d, 0
    jl      .build_done
    mov     rdi, rbx
    mov     esi, r13d
    mov     edx, r12d
    call    sift_down
    dec     r13d
    jmp     .build
.build_done:
    mov     r13d, r12d
    dec     r13d
.extract:
    mov     eax, dword [rbx]
    mov     ecx, dword [rbx + r13*4]
    mov     dword [rbx], ecx
    mov     dword [rbx + r13*4], eax
    mov     rdi, rbx
    xor     esi, esi
    mov     edx, r13d
    call    sift_down
    dec     r13d
    jnz     .extract

    ; 依次检查是否来得及
.scan_start:
    xor     ecx, ecx
.scan:
    cmp     ecx, r12d
    jge     .all
    movsxd  rax, dword [rbx + rcx*4]
    cmp     rax, rcx
    jle     .stop
    inc     ecx
    jmp     .scan
.stop:
    mov     eax, ecx
    jmp     .done
.all:
    mov     eax, r12d
    jmp     .done
.zero:
    xor     eax, eax
.done:
    pop     r13
    pop     r12
    pop     rbx
    ret

; void sift_down(int *a, int start, int end)
; 维护大顶堆，end 为开区间；rdi = a, esi = start, edx = end
sift_down:
    mov     eax, esi
    mov     r8d, dword [rdi + rax*4]
.loop:
    lea     ecx, [rax*2 + 1]
    cmp     ecx, edx
    jge     .place
    lea     r9d, [rcx + 1]
    cmp     r9d, edx
    jge     .no_right
    mov     r10d, dword [rdi + rcx*4]
    mov     r11d, dword [rdi + r9*4]
    cmp     r11d, r10d
    jle     .no_right
    mov     ecx, r9d
.no_right:
    mov     r9d, dword [rdi + rcx*4]
    cmp     r8d, r9d
    jge     .place
    mov     dword [rdi + rax*4], r9d
    mov     eax, ecx
    jmp     .loop
.place:
    mov     dword [rdi + rax*4], r8d
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
