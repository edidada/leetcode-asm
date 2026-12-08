; LeetCode 3440. Reschedule Meetings for Maximum Free Time II
; int maxFreeTime(int eventTime, int *startTime, int startTimeSize,
;                 int *endTime, int endTimeSize)
; At most one meeting is moved.  If meeting i is moved, gaps i and i+1 merge
; with its duration; this is only possible when the duration fits into some
; other gap.  Prefix/suffix maxima answer that check in O(1).
;
; System V AMD64 ABI: edi = eventTime, rsi = startTime, edx = startTimeSize,
;                      rcx = endTime, r8d = endTimeSize

default rel

section .bss
align 4
rf_gaps:
    resd 100005
rf_pre:
    resd 100005
rf_suf:
    resd 100005

section .text
global maxFreeTime
maxFreeTime:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15

    mov     r12d, edi               ; eventTime
    mov     r13, rsi                ; startTime
    mov     r14, rcx                ; endTime
    mov     ebx, edx                ; n
    test    ebx, ebx
    jnz     .with_meetings
    mov     eax, r12d
    jmp     .out

.with_meetings:
    lea     r15, [rel rf_gaps]
    mov     eax, dword [r13]
    mov     dword [r15], eax        ; gap[0]
    mov     ecx, 1
.gap_loop:
    cmp     ecx, ebx
    jge     .last_gap
    mov     eax, dword [r13 + rcx*4]
    mov     edx, dword [r14 + rcx*4 - 4]
    sub     eax, edx
    mov     dword [r15 + rcx*4], eax
    inc     ecx
    jmp     .gap_loop
.last_gap:
    mov     eax, r12d
    mov     edx, dword [r14 + rbx*4 - 4]
    sub     eax, edx
    mov     dword [r15 + rbx*4], eax

    ; prefix maximum of gaps
    lea     r8, [rel rf_pre]
    mov     eax, dword [r15]
    mov     dword [r8], eax
    mov     ecx, 1
.pre_loop:
    cmp     ecx, ebx
    jg      .pre_done
    mov     eax, dword [r8 + rcx*4 - 4]
    cmp     dword [r15 + rcx*4], eax
    cmovg   eax, dword [r15 + rcx*4]
    mov     dword [r8 + rcx*4], eax
    inc     ecx
    jmp     .pre_loop
.pre_done:

    ; suffix maximum of gaps
    lea     r9, [rel rf_suf]
    mov     eax, dword [r15 + rbx*4]
    mov     dword [r9 + rbx*4], eax
    mov     ecx, ebx
    dec     ecx
.suf_loop:
    cmp     ecx, 0
    jl      .suf_done
    mov     eax, dword [r9 + rcx*4 + 4]
    cmp     dword [r15 + rcx*4], eax
    cmovg   eax, dword [r15 + rcx*4]
    mov     dword [r9 + rcx*4], eax
    dec     ecx
    jmp     .suf_loop
.suf_done:

    ; baseline: the largest untouched gap
    mov     ebp, dword [r8 + rbx*4] ; candidate answer

    xor     ecx, ecx                ; meeting index
.meeting_loop:
    cmp     ecx, ebx
    jge     .meetings_done
    mov     eax, dword [r14 + rcx*4]
    sub     eax, dword [r13 + rcx*4] ; duration
    mov     r10d, eax

    ; moving the meeting to an edge of its own two gaps merges them
    mov     eax, dword [r15 + rcx*4]
    add     eax, dword [r15 + rcx*4 + 4]
    cmp     eax, ebp
    cmovg   ebp, eax

    ; largest gap strictly before gap[i]
    xor     r11d, r11d
    cmp     ecx, 1
    jl      .no_left
    mov     r11d, dword [r8 + rcx*4 - 4]
.no_left:
    ; largest gap strictly after gap[i+1]
    lea     edx, [rcx + 2]
    cmp     edx, ebx
    jg      .no_right
    mov     eax, dword [r9 + rdx*4]
    cmp     eax, r11d
    cmovg   r11d, eax
.no_right:
    cmp     r11d, r10d
    jl      .next_meeting

    ; the whole affected range becomes free
    mov     eax, dword [r15 + rcx*4]
    add     eax, r10d
    add     eax, dword [r15 + rcx*4 + 4]
    cmp     eax, ebp
    cmovg   ebp, eax

.next_meeting:
    inc     ecx
    jmp     .meeting_loop
.meetings_done:

    mov     eax, ebp
.out:
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
