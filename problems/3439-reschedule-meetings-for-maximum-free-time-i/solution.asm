; LeetCode 3439. Reschedule Meetings for Maximum Free Time I
; int maxFreeTime(int eventTime, int k, int *startTime, int startTimeSize,
;                 int *endTime, int endTimeSize)
; Moving k meetings can merge k+1 consecutive free gaps.  Build the n+1
; gaps and take the maximum sum of a window of k+1 gaps.
;
; System V AMD64 ABI: edi = eventTime, esi = k, rdx = startTime,
;                      ecx = startTimeSize, r8 = endTime, r9d = endTimeSize

default rel

section .bss
align 4
rm_gaps:
    resd 100005

section .text
global maxFreeTime
maxFreeTime:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15

    mov     r12d, edi               ; eventTime
    mov     r13d, esi               ; k
    mov     r14, rdx                ; startTime
    mov     r15, r8                 ; endTime
    mov     ebx, ecx                ; n

    lea     r10, [rel rm_gaps]
    test    ebx, ebx
    jnz     .with_meetings
    mov     dword [r10], r12d
    jmp     .filled

.with_meetings:
    mov     eax, dword [r14]
    mov     dword [r10], eax        ; gap[0]
    mov     ecx, 1
.gap_loop:
    cmp     ecx, ebx
    jge     .last_gap
    mov     eax, dword [r14 + rcx*4]
    mov     edx, dword [r15 + rcx*4 - 4]
    sub     eax, edx
    mov     dword [r10 + rcx*4], eax
    inc     ecx
    jmp     .gap_loop
.last_gap:
    mov     eax, r12d
    mov     edx, dword [r15 + rbx*4 - 4]
    sub     eax, edx
    mov     dword [r10 + rbx*4], eax
.filled:

    ; number of gaps = n + 1
    lea     r11d, [rbx + 1]
    cmp     r13d, r11d
    jl      .sliding
    mov     eax, r12d               ; all meetings can be moved
    jmp     .out

.sliding:
    xor     eax, eax                ; answer
    xor     r8d, r8d                ; window sum
    xor     ecx, ecx                ; i
.slide_loop:
    cmp     ecx, r11d
    jge     .slide_done
    add     r8d, dword [r10 + rcx*4]
    cmp     ecx, r13d
    jl      .slide_next
    cmp     r8d, eax
    cmovg   eax, r8d
    mov     edx, ecx
    sub     edx, r13d
    sub     r8d, dword [r10 + rdx*4]
.slide_next:
    inc     ecx
    jmp     .slide_loop
.slide_done:

.out:
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
