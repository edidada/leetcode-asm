; LeetCode 3433. Count Mentions per User
; int *countMentions(int numberOfUsers, char **events, int eventsSize,
;                    int *returnSize)
; Each event string is "<TYPE> <time> <data>", for example
; "MESSAGE 10 id1 id0", "OFFLINE 11 0" or "MESSAGE 71 HERE".
; Sort by time (OFFLINE before MESSAGE at equal time), track for how long
; each user is offline, and count mentions.
;
; System V AMD64 ABI: edi = numberOfUsers, rsi = events,
;                      edx = eventsSize, rcx = returnSize

default rel

section .bss
align 4
cm_mentions:
    resd 128
cm_until:
    resd 128
cm_time:
    resd 128
cm_prio:
    resd 128
cm_ptr:
    resq 128
cm_data:
    resq 128
cm_key:
    resq 1
cm_ret:
    resq 1

section .text
global countMentions
countMentions:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15

    mov     r12d, edi               ; numberOfUsers
    mov     qword [rel cm_ret], rcx

    lea     r13, [rel cm_mentions]
    lea     r14, [rel cm_until]
    xor     eax, eax
.clear:
    cmp     eax, r12d
    jge     .clear_done
    mov     dword [r13 + rax*4], 0
    mov     dword [r14 + rax*4], 0
    inc     eax
    jmp     .clear
.clear_done:

    ; parse all events: priority, time, data pointer
    lea     r15, [rel cm_ptr]
    lea     r11, [rel cm_time]
    lea     r10, [rel cm_prio]
    lea     r9,  [rel cm_data]
    xor     ebx, ebx
.fill:
    cmp     ebx, edx
    jge     .fill_done
    mov     rbp, qword [rsi + rbx*8]
    mov     qword [r15 + rbx*8], rbp

    xor     eax, eax
    cmp     byte [rbp], 'O'
    jne     .prio_msg
    jmp     .prio_store
.prio_msg:
    mov     eax, 1
.prio_store:
    mov     dword [r10 + rbx*4], eax

    mov     rcx, rbp
.skip_type:
    cmp     byte [rcx], ' '
    je      .time_start
    inc     rcx
    jmp     .skip_type
.time_start:
    inc     rcx
    xor     eax, eax
.parse_time:
    movzx   edi, byte [rcx]
    sub     edi, '0'
    cmp     edi, 9
    ja      .time_done
    imul    eax, 10
    add     eax, edi
    inc     rcx
    jmp     .parse_time
.time_done:
    mov     dword [r11 + rbx*4], eax
    cmp     byte [rcx], ' '
    jne     .no_data
    inc     rcx
.no_data:
    mov     qword [r9 + rbx*8], rcx
    inc     ebx
    jmp     .fill
.fill_done:

    lea     rsi, [rel cm_data]      ; data pointer array

    ; insertion sort by (time asc, OFFLINE before MESSAGE)
    mov     ebx, 1
.sort_i:
    cmp     ebx, edx
    jge     .sort_done
    mov     rbp, qword [r15 + rbx*8]
    mov     r8d, dword [r11 + rbx*4]
    mov     r9d, dword [r10 + rbx*4]
    mov     rax, qword [rsi + rbx*8]
    mov     qword [rel cm_key], rax
    lea     ecx, [rbx - 1]
.sort_j:
    cmp     ecx, 0
    jl      .sort_place
    mov     eax, dword [r11 + rcx*4]
    cmp     eax, r8d
    jg      .sort_shift
    jl      .sort_place
    mov     eax, dword [r10 + rcx*4]
    cmp     eax, r9d
    jle     .sort_place
.sort_shift:
    mov     rax, qword [r15 + rcx*8]
    mov     qword [r15 + rcx*8 + 8], rax
    mov     eax, dword [r11 + rcx*4]
    mov     dword [r11 + rcx*4 + 4], eax
    mov     eax, dword [r10 + rcx*4]
    mov     dword [r10 + rcx*4 + 4], eax
    mov     rax, qword [rsi + rcx*8]
    mov     qword [rsi + rcx*8 + 8], rax
    dec     ecx
    jmp     .sort_j
.sort_place:
    inc     ecx
    mov     qword [r15 + rcx*8], rbp
    mov     dword [r11 + rcx*4], r8d
    mov     dword [r10 + rcx*4], r9d
    mov     rax, qword [rel cm_key]
    mov     qword [rsi + rcx*8], rax
    inc     ebx
    jmp     .sort_i
.sort_done:

    ; process events in order
    xor     ebx, ebx
.event_loop:
    cmp     ebx, edx
    jge     .events_done
    mov     rbp, qword [r15 + rbx*8]
    mov     r8d, dword [r11 + rbx*4]    ; timestamp
    mov     r9,  qword [rsi + rbx*8]    ; data

    cmp     byte [rbp], 'O'
    jne     .message

    ; OFFLINE: data is the raw user id
    xor     eax, eax
.off_digits:
    movzx   ecx, byte [r9]
    sub     ecx, '0'
    cmp     ecx, 9
    ja      .off_done
    imul    eax, 10
    add     eax, ecx
    inc     r9
    jmp     .off_digits
.off_done:
    lea     ecx, [r8d + 60]
    mov     dword [r14 + rax*4], ecx
    jmp     .next_event

.message:
    movzx   eax, byte [r9]
    cmp     al, 'A'
    je      .all
    cmp     al, 'H'
    je      .here

    ; direct "id<number>" tokens separated by spaces
    mov     rcx, r9
.token:
    movzx   eax, byte [rcx]
    test    al, al
    jz      .next_event
    cmp     al, ' '
    jne     .parse_id
    inc     rcx
    jmp     .token
.parse_id:
    lea     rdi, [rcx + 2]
    xor     eax, eax
.id_digits:
    movzx   ebp, byte [rdi]
    sub     ebp, '0'
    cmp     ebp, 9
    ja      .id_done
    imul    eax, 10
    add     eax, ebp
    inc     rdi
    jmp     .id_digits
.id_done:
    ; explicit "id<number>" mentions count even if the user is offline
    inc     dword [r13 + rax*4]
.token_next:
    mov     rcx, rdi
    jmp     .token

.all:
    xor     ecx, ecx
.all_loop:
    cmp     ecx, r12d
    jge     .next_event
    inc     dword [r13 + rcx*4]
    inc     ecx
    jmp     .all_loop

.here:
    xor     ecx, ecx
.here_loop:
    cmp     ecx, r12d
    jge     .next_event
    cmp     dword [r14 + rcx*4], r8d
    jg      .here_skip
    inc     dword [r13 + rcx*4]
.here_skip:
    inc     ecx
    jmp     .here_loop

.next_event:
    inc     ebx
    jmp     .event_loop
.events_done:

    mov     rcx, qword [rel cm_ret]
    mov     dword [rcx], r12d
    mov     rax, r13
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
