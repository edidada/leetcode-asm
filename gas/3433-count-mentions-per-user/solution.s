# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3433. Count Mentions per User
    # int *countMentions(int numberOfUsers, char **events, int eventsSize,
    #                    int *returnSize)
    # Each event string is "<TYPE> <time> <data>", for example
    # "MESSAGE 10 id1 id0", "OFFLINE 11 0" or "MESSAGE 71 HERE".
    # Sort by time (OFFLINE before MESSAGE at equal time), track for how long
    # each user is offline, and count mentions.
    #
    # System V AMD64 ABI: edi = numberOfUsers, rsi = events,
    #                      edx = eventsSize, rcx = returnSize
    .bss
    .balign 4
cm_mentions:
    .zero 128 * 4
cm_until:
    .zero 128 * 4
cm_time:
    .zero 128 * 4
cm_prio:
    .zero 128 * 4
cm_ptr:
    .zero 128 * 8
cm_data:
    .zero 128 * 8
cm_key:
    .zero 1 * 8
cm_ret:
    .zero 1 * 8
    .text
    .globl countMentions
countMentions:
    pushq %rbx
    pushq %rbp
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    movl %edi, %r12d  # numberOfUsers
    movq %rcx, cm_ret(%rip)
    leaq cm_mentions(%rip), %r13
    leaq cm_until(%rip), %r14
    xorl %eax, %eax
.LcountMentionsclear:
    cmpl %r12d, %eax
    jge .LcountMentionsclear_done
    movl $0, (%r13,%rax,4)
    movl $0, (%r14,%rax,4)
    incl %eax
    jmp .LcountMentionsclear
.LcountMentionsclear_done:
    # parse all events: priority, time, data pointer
    leaq cm_ptr(%rip), %r15
    leaq cm_time(%rip), %r11
    leaq cm_prio(%rip), %r10
    leaq cm_data(%rip), %r9
    xorl %ebx, %ebx
.LcountMentionsfill:
    cmpl %edx, %ebx
    jge .LcountMentionsfill_done
    movq (%rsi,%rbx,8), %rbp
    movq %rbp, (%r15,%rbx,8)
    xorl %eax, %eax
    cmpb $79, (%rbp)
    jne .LcountMentionsprio_msg
    jmp .LcountMentionsprio_store
.LcountMentionsprio_msg:
    movl $1, %eax
.LcountMentionsprio_store:
    movl %eax, (%r10,%rbx,4)
    movq %rbp, %rcx
.LcountMentionsskip_type:
    cmpb $32, (%rcx)
    je .LcountMentionstime_start
    incq %rcx
    jmp .LcountMentionsskip_type
.LcountMentionstime_start:
    incq %rcx
    xorl %eax, %eax
.LcountMentionsparse_time:
    movzbl (%rcx), %edi
    subl $48, %edi
    cmpl $9, %edi
    ja .LcountMentionstime_done
    imull $10, %eax
    addl %edi, %eax
    incq %rcx
    jmp .LcountMentionsparse_time
.LcountMentionstime_done:
    movl %eax, (%r11,%rbx,4)
    cmpb $32, (%rcx)
    jne .LcountMentionsno_data
    incq %rcx
.LcountMentionsno_data:
    movq %rcx, (%r9,%rbx,8)
    incl %ebx
    jmp .LcountMentionsfill
.LcountMentionsfill_done:
    leaq cm_data(%rip), %rsi  # data pointer array
    # insertion sort by (time asc, OFFLINE before MESSAGE)
    movl $1, %ebx
.LcountMentionssort_i:
    cmpl %edx, %ebx
    jge .LcountMentionssort_done
    movq (%r15,%rbx,8), %rbp
    movl (%r11,%rbx,4), %r8d
    movl (%r10,%rbx,4), %r9d
    movq (%rsi,%rbx,8), %rax
    movq %rax, cm_key(%rip)
    leal -1(%rbx), %ecx
.LcountMentionssort_j:
    cmpl $0, %ecx
    jl .LcountMentionssort_place
    movl (%r11,%rcx,4), %eax
    cmpl %r8d, %eax
    jg .LcountMentionssort_shift
    jl .LcountMentionssort_place
    movl (%r10,%rcx,4), %eax
    cmpl %r9d, %eax
    jle .LcountMentionssort_place
.LcountMentionssort_shift:
    movq (%r15,%rcx,8), %rax
    movq %rax, 8(%r15,%rcx,8)
    movl (%r11,%rcx,4), %eax
    movl %eax, 4(%r11,%rcx,4)
    movl (%r10,%rcx,4), %eax
    movl %eax, 4(%r10,%rcx,4)
    movq (%rsi,%rcx,8), %rax
    movq %rax, 8(%rsi,%rcx,8)
    decl %ecx
    jmp .LcountMentionssort_j
.LcountMentionssort_place:
    incl %ecx
    movq %rbp, (%r15,%rcx,8)
    movl %r8d, (%r11,%rcx,4)
    movl %r9d, (%r10,%rcx,4)
    movq cm_key(%rip), %rax
    movq %rax, (%rsi,%rcx,8)
    incl %ebx
    jmp .LcountMentionssort_i
.LcountMentionssort_done:
    # process events in order
    xorl %ebx, %ebx
.LcountMentionsevent_loop:
    cmpl %edx, %ebx
    jge .LcountMentionsevents_done
    movq (%r15,%rbx,8), %rbp
    movl (%r11,%rbx,4), %r8d  # timestamp
    movq (%rsi,%rbx,8), %r9  # data
    cmpb $79, (%rbp)
    jne .LcountMentionsmessage
    # OFFLINE: data is the raw user id
    xorl %eax, %eax
.LcountMentionsoff_digits:
    movzbl (%r9), %ecx
    subl $48, %ecx
    cmpl $9, %ecx
    ja .LcountMentionsoff_done
    imull $10, %eax
    addl %ecx, %eax
    incq %r9
    jmp .LcountMentionsoff_digits
.LcountMentionsoff_done:
    leal 60(%r8d), %ecx
    movl %ecx, (%r14,%rax,4)
    jmp .LcountMentionsnext_event
.LcountMentionsmessage:
    movzbl (%r9), %eax
    cmpb $65, %al
    je .LcountMentionsall
    cmpb $72, %al
    je .LcountMentionshere
    # direct "id<number>" tokens separated by spaces
    movq %r9, %rcx
.LcountMentionstoken:
    movzbl (%rcx), %eax
    testb %al, %al
    jz .LcountMentionsnext_event
    cmpb $32, %al
    jne .LcountMentionsparse_id
    incq %rcx
    jmp .LcountMentionstoken
.LcountMentionsparse_id:
    leaq 2(%rcx), %rdi
    xorl %eax, %eax
.LcountMentionsid_digits:
    movzbl (%rdi), %ebp
    subl $48, %ebp
    cmpl $9, %ebp
    ja .LcountMentionsid_done
    imull $10, %eax
    addl %ebp, %eax
    incq %rdi
    jmp .LcountMentionsid_digits
.LcountMentionsid_done:
    # explicit "id<number>" mentions count even if the user is offline
    incl (%r13,%rax,4)
.LcountMentionstoken_next:
    movq %rdi, %rcx
    jmp .LcountMentionstoken
.LcountMentionsall:
    xorl %ecx, %ecx
.LcountMentionsall_loop:
    cmpl %r12d, %ecx
    jge .LcountMentionsnext_event
    incl (%r13,%rcx,4)
    incl %ecx
    jmp .LcountMentionsall_loop
.LcountMentionshere:
    xorl %ecx, %ecx
.LcountMentionshere_loop:
    cmpl %r12d, %ecx
    jge .LcountMentionsnext_event
    cmpl %r8d, (%r14,%rcx,4)
    jg .LcountMentionshere_skip
    incl (%r13,%rcx,4)
.LcountMentionshere_skip:
    incl %ecx
    jmp .LcountMentionshere_loop
.LcountMentionsnext_event:
    incl %ebx
    jmp .LcountMentionsevent_loop
.LcountMentionsevents_done:
    movq cm_ret(%rip), %rcx
    movl %r12d, (%rcx)
    movq %r13, %rax
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbp
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

