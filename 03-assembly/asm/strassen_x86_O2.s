.LC0:
        .string "strassen: workspace overflow\n"
"ws_alloc.part.0":
        sub     rsp, 8
        mov     edi, OFFSET FLAT:.LC0
        mov     edx, 29
        mov     rcx, QWORD PTR "stderr"[rip]
        mov     esi, 1
        call    "fwrite"
        mov     edi, 1
        call    "exit"
.LC1:
        .string "strassen: out of memory (%zu doubles)\n"
"ws_ensure.part.0":
        sub     rsp, 8
        mov     rdx, rdi
        mov     rdi, QWORD PTR "stderr"[rip]
        xor     eax, eax
        mov     esi, OFFSET FLAT:.LC1
        call    "fprintf"
        mov     edi, 1
        call    "exit"
"strassen_rec":
        sub     rsp, 264
        mov     QWORD PTR [rsp+224], rbp
        mov     ebp, DWORD PTR [rsp+272]
        mov     QWORD PTR [rsp+232], r12
        mov     r12, rdx
        cmp     ebp, 16
        jle     .L85
        mov     eax, ebp
        mov     QWORD PTR [rsp+216], rbx
        mov     rbx, QWORD PTR "ws_top"[rip]
        sar     eax
        mov     QWORD PTR [rsp+40], rdx
        mov     rdx, QWORD PTR "ws_cap"[rip]
        mov     DWORD PTR [rsp], eax
        mov     QWORD PTR [rsp+64], rax
        imul    rax, rax
        mov     QWORD PTR [rsp+56], rbx
        mov     QWORD PTR [rsp+240], r13
        add     rbx, rax
        mov     QWORD PTR [rsp+248], r14
        mov     QWORD PTR [rsp+256], r15
        mov     DWORD PTR [rsp+176], r9d
        mov     QWORD PTR [rsp+24], r8
        mov     DWORD PTR [rsp+48], ecx
        mov     DWORD PTR [rsp+180], esi
        mov     QWORD PTR [rsp+168], rdi
        cmp     rdx, rbx
        jb      .L23
        lea     r11, [rax+rbx]
        cmp     rdx, r11
        jb      .L86
        lea     r10, [rax+r11]
        cmp     rdx, r10
        jb      .L87
        lea     r9, [rax+r10]
        cmp     rdx, r9
        jb      .L88
        lea     r8, [rax+r9]
        cmp     rdx, r8
        jb      .L89
        lea     rdi, [rax+r8]
        cmp     rdx, rdi
        jb      .L90
        lea     rsi, [rax+rdi]
        cmp     rdx, rsi
        jb      .L91
        lea     rcx, [rax+rsi]
        cmp     rdx, rcx
        jb      .L92
        add     rax, rcx
        cmp     rdx, rax
        jb      .L93
        mov     rdx, QWORD PTR "ws"[rip]
        mov     QWORD PTR "ws_top"[rip], rax
        mov     r14, QWORD PTR [rsp+56]
        movsxd  r15, DWORD PTR [rsp+176]
        lea     rbx, [rdx+rbx*8]
        lea     rdi, [rdx+rdi*8]
        mov     QWORD PTR [rsp+104], rbx
        lea     rbx, [rdx+r11*8]
        lea     r14, [rdx+r14*8]
        sal     r15, 3
        mov     QWORD PTR [rsp+96], rbx
        lea     rbx, [rdx+r10*8]
        mov     QWORD PTR [rsp+128], rdi
        lea     rdi, [rdx+rcx*8]
        mov     rcx, QWORD PTR [rsp+24]
        mov     QWORD PTR [rsp+88], rbx
        lea     rbx, [rdx+r9*8]
        lea     r9, [rdx+rsi*8]
        mov     rsi, QWORD PTR [rsp+40]
        mov     QWORD PTR [rsp+16], rdi
        mov     rdi, QWORD PTR [rsp+64]
        mov     QWORD PTR [rsp+80], rbx
        lea     rbx, [rdx+r8*8]
        mov     r11, rsi
        xor     r8d, r8d
        mov     QWORD PTR [rsp+72], rbx
        lea     rbx, [0+rdi*8]
        mov     rdx, rdi
        lea     rax, [rsi+rbx]
        mov     QWORD PTR [rsp+112], r14
        lea     r13, [rcx+rbx]
        mov     QWORD PTR [rsp+120], rax
        movsxd  rax, DWORD PTR [rsp+48]
        mov     QWORD PTR [rsp+8], r9
        sal     rax, 3
        mov     QWORD PTR [rsp+136], r9
        imul    rdx, rax
        lea     r14, [rsi+rdx]
        lea     rdx, [rax+8]
        imul    rdx, rdi
        lea     r12, [rsi+rdx]
        mov     rdx, rdi
        imul    rdx, r15
        mov     QWORD PTR [rsp+144], r12
        lea     rbp, [rcx+rdx]
        lea     rdx, [r15+8]
        imul    rdx, rdi
        lea     rdi, [rcx+rdx]
        mov     rcx, rsi
        mov     rsi, r12
        mov     QWORD PTR [rsp+32], rdi
        mov     rdi, r9
        mov     r9d, DWORD PTR [rsp]
.L32:
        xor     edx, edx
.L31:
        movsd   xmm0, QWORD PTR [rcx+rdx]
        addsd   xmm0, QWORD PTR [rsi+rdx]
        movsd   QWORD PTR [rdi+rdx], xmm0
        add     rdx, 8
        cmp     rbx, rdx
        jne     .L31
        add     r8d, 1
        add     rcx, rax
        add     rsi, rax
        add     rdi, rbx
        cmp     r9d, r8d
        jne     .L32
        mov     rsi, QWORD PTR [rsp+32]
        mov     rdi, QWORD PTR [rsp+16]
        xor     r8d, r8d
        mov     rcx, QWORD PTR [rsp+24]
        mov     r9d, DWORD PTR [rsp]
        mov     QWORD PTR [rsp+160], rsi
        mov     QWORD PTR [rsp+152], rdi
        mov     r10, rcx
.L34:
        xor     edx, edx
.L33:
        movsd   xmm0, QWORD PTR [rcx+rdx]
        addsd   xmm0, QWORD PTR [rsi+rdx]
        movsd   QWORD PTR [rdi+rdx], xmm0
        add     rdx, 8
        cmp     rbx, rdx
        jne     .L33
        add     r8d, 1
        add     rcx, r15
        add     rsi, r15
        add     rdi, rbx
        cmp     r9d, r8d
        jne     .L34
        mov     QWORD PTR [rsp+200], r11
        sub     rsp, 8
        mov     QWORD PTR [rsp+200], r10
        mov     QWORD PTR [rsp+192], rax
        mov     ecx, DWORD PTR [rsp+8]
        push    rcx
        mov     r8, QWORD PTR [rsp+32]
        mov     r9d, ecx
        mov     esi, ecx
        mov     rdi, QWORD PTR [rsp+128]
        mov     rdx, QWORD PTR [rsp+24]
        mov     DWORD PTR [rsp+16], ecx
        call    "strassen_rec"
        pop     r11
        pop     rax
        mov     rsi, r12
        mov     rdi, QWORD PTR [rsp+8]
        mov     r9d, DWORD PTR [rsp]
        mov     rcx, r14
        xor     r8d, r8d
        mov     r11, QWORD PTR [rsp+200]
        mov     r10, QWORD PTR [rsp+192]
        mov     rax, QWORD PTR [rsp+184]
.L36:
        xor     edx, edx
.L35:
        movsd   xmm0, QWORD PTR [rcx+rdx]
        addsd   xmm0, QWORD PTR [rsi+rdx]
        movsd   QWORD PTR [rdi+rdx], xmm0
        add     rdx, 8
        cmp     rbx, rdx
        jne     .L35
        add     r8d, 1
        add     rcx, rax
        add     rsi, rax
        add     rdi, rbx
        cmp     r9d, r8d
        jne     .L36
        mov     QWORD PTR [rsp+200], r11
        sub     rsp, 8
        mov     QWORD PTR [rsp+200], r10
        mov     QWORD PTR [rsp+192], rax
        mov     ecx, DWORD PTR [rsp+8]
        push    rcx
        mov     r8, QWORD PTR [rsp+40]
        mov     esi, ecx
        mov     rdi, QWORD PTR [rsp+120]
        mov     r9d, DWORD PTR [rsp+192]
        mov     rdx, QWORD PTR [rsp+24]
        mov     DWORD PTR [rsp+16], ecx
        call    "strassen_rec"
        pop     r9
        pop     r10
        mov     rcx, r13
        mov     rdi, QWORD PTR [rsp+8]
        mov     rsi, QWORD PTR [rsp+32]
        xor     r8d, r8d
        mov     r9d, DWORD PTR [rsp]
        mov     r11, QWORD PTR [rsp+200]
        mov     r10, QWORD PTR [rsp+192]
        mov     rax, QWORD PTR [rsp+184]
.L38:
        xor     edx, edx
.L37:
        movsd   xmm0, QWORD PTR [rcx+rdx]
        subsd   xmm0, QWORD PTR [rsi+rdx]
        movsd   QWORD PTR [rdi+rdx], xmm0
        add     rdx, 8
        cmp     rbx, rdx
        jne     .L37
        add     r8d, 1
        add     rcx, r15
        add     rsi, r15
        add     rdi, rbx
        cmp     r9d, r8d
        jne     .L38
        mov     QWORD PTR [rsp+200], r11
        sub     rsp, 8
        mov     QWORD PTR [rsp+200], r10
        mov     QWORD PTR [rsp+192], rax
        mov     r9d, DWORD PTR [rsp+8]
        push    r9
        mov     ecx, DWORD PTR [rsp+64]
        mov     esi, r9d
        mov     r8, QWORD PTR [rsp+24]
        mov     rdx, QWORD PTR [rsp+56]
        mov     rdi, QWORD PTR [rsp+112]
        mov     DWORD PTR [rsp+16], r9d
        call    "strassen_rec"
        pop     rdi
        pop     r8
        mov     rcx, rbp
        mov     rdi, QWORD PTR [rsp+8]
        mov     rsi, QWORD PTR [rsp+24]
        xor     r8d, r8d
        mov     r9d, DWORD PTR [rsp]
        mov     r11, QWORD PTR [rsp+200]
        mov     r10, QWORD PTR [rsp+192]
        mov     rax, QWORD PTR [rsp+184]
.L40:
        xor     edx, edx
.L39:
        movsd   xmm0, QWORD PTR [rcx+rdx]
        subsd   xmm0, QWORD PTR [rsi+rdx]
        movsd   QWORD PTR [rdi+rdx], xmm0
        add     rdx, 8
        cmp     rbx, rdx
        jne     .L39
        add     r8d, 1
        add     rcx, r15
        add     rsi, r15
        add     rdi, rbx
        cmp     r9d, r8d
        jne     .L40
        mov     QWORD PTR [rsp+192], r11
        sub     rsp, 8
        mov     rdx, r12
        mov     QWORD PTR [rsp+192], r10
        mov     QWORD PTR [rsp+32], rax
        mov     r9d, DWORD PTR [rsp+8]
        push    r9
        mov     r8, QWORD PTR [rsp+24]
        mov     esi, r9d
        mov     rdi, QWORD PTR [rsp+104]
        mov     ecx, DWORD PTR [rsp+64]
        mov     DWORD PTR [rsp+16], r9d
        call    "strassen_rec"
        mov     r12, QWORD PTR [rsp+136]
        pop     rcx
        xor     r8d, r8d
        pop     rsi
        mov     rdi, QWORD PTR [rsp+8]
        mov     rcx, QWORD PTR [rsp+40]
        mov     r9d, DWORD PTR [rsp]
        mov     rsi, r12
        mov     r11, QWORD PTR [rsp+192]
        mov     r10, QWORD PTR [rsp+184]
        mov     rax, QWORD PTR [rsp+24]
.L42:
        xor     edx, edx
.L41:
        movsd   xmm0, QWORD PTR [rcx+rdx]
        addsd   xmm0, QWORD PTR [rsi+rdx]
        movsd   QWORD PTR [rdi+rdx], xmm0
        add     rdx, 8
        cmp     rbx, rdx
        jne     .L41
        add     r8d, 1
        add     rcx, rax
        add     rsi, rax
        add     rdi, rbx
        cmp     r9d, r8d
        jne     .L42
        mov     QWORD PTR [rsp+48], r11
        sub     rsp, 8
        mov     QWORD PTR [rsp+48], r10
        mov     QWORD PTR [rsp+32], rax
        mov     eax, DWORD PTR [rsp+8]
        push    rax
        mov     rdi, QWORD PTR [rsp+96]
        mov     ecx, eax
        mov     esi, eax
        mov     r9d, DWORD PTR [rsp+192]
        mov     r8, QWORD PTR [rsp+48]
        mov     rdx, QWORD PTR [rsp+24]
        mov     DWORD PTR [rsp+16], eax
        call    "strassen_rec"
        pop     rax
        pop     rdx
        xor     esi, esi
        mov     rcx, QWORD PTR [rsp+8]
        mov     edi, DWORD PTR [rsp]
        mov     r11, QWORD PTR [rsp+48]
        mov     r10, QWORD PTR [rsp+40]
        mov     rax, QWORD PTR [rsp+24]
.L44:
        xor     edx, edx
.L43:
        movsd   xmm0, QWORD PTR [r14+rdx]
        subsd   xmm0, QWORD PTR [r11+rdx]
        movsd   QWORD PTR [rcx+rdx], xmm0
        add     rdx, 8
        cmp     rbx, rdx
        jne     .L43
        add     esi, 1
        add     r14, rax
        add     r11, rax
        add     rcx, rbx
        cmp     edi, esi
        jne     .L44
        mov     rcx, QWORD PTR [rsp+16]
        mov     edi, DWORD PTR [rsp]
        xor     esi, esi
.L46:
        xor     edx, edx
.L45:
        movsd   xmm0, QWORD PTR [r10+rdx]
        addsd   xmm0, QWORD PTR [r13+0+rdx]
        movsd   QWORD PTR [rcx+rdx], xmm0
        add     rdx, 8
        cmp     rbx, rdx
        jne     .L45
        add     esi, 1
        add     r10, r15
        add     r13, r15
        add     rcx, rbx
        cmp     edi, esi
        jne     .L46
        mov     QWORD PTR [rsp+24], rax
        sub     rsp, 8
        mov     r14d, DWORD PTR [rsp+8]
        push    r14
        mov     r8, QWORD PTR [rsp+32]
        mov     ecx, r14d
        mov     esi, r14d
        mov     rdi, QWORD PTR [rsp+88]
        mov     rdx, QWORD PTR [rsp+24]
        mov     r9d, r14d
        call    "strassen_rec"
        pop     r13
        pop     rax
        xor     ecx, ecx
        mov     rsi, QWORD PTR [rsp+136]
        mov     rdi, QWORD PTR [rsp+144]
        mov     r8d, r14d
        mov     rax, QWORD PTR [rsp+24]
.L48:
        xor     edx, edx
.L47:
        movsd   xmm0, QWORD PTR [r12+rdx]
        subsd   xmm0, QWORD PTR [rdi+rdx]
        movsd   QWORD PTR [rsi+rdx], xmm0
        add     rdx, 8
        cmp     rbx, rdx
        jne     .L47
        add     ecx, 1
        add     r12, rax
        add     rdi, rax
        add     rsi, rbx
        cmp     r8d, ecx
        jne     .L48
        mov     edi, DWORD PTR [rsp]
        mov     rcx, QWORD PTR [rsp+152]
        xor     edx, edx
        mov     rsi, QWORD PTR [rsp+160]
.L50:
        xor     eax, eax
.L49:
        movsd   xmm0, QWORD PTR [rbp+0+rax]
        addsd   xmm0, QWORD PTR [rsi+rax]
        movsd   QWORD PTR [rcx+rax], xmm0
        add     rax, 8
        cmp     rbx, rax
        jne     .L49
        add     edx, 1
        add     rbp, r15
        add     rsi, r15
        add     rcx, rbx
        cmp     edi, edx
        jne     .L50
        sub     rsp, 8
        mov     esi, DWORD PTR [rsp+8]
        push    rsi
        mov     rbp, QWORD PTR [rsp+144]
        mov     r9d, esi
        mov     ecx, esi
        mov     r8, QWORD PTR [rsp+32]
        mov     rdx, QWORD PTR [rsp+24]
        mov     rdi, rbp
        call    "strassen_rec"
        mov     r13, QWORD PTR [rsp+80]
        movsxd  rax, DWORD PTR [rsp+196]
        mov     r14, QWORD PTR [rsp+184]
        mov     r8, QWORD PTR [rsp+128]
        lea     r15, [0+rax*8]
        sub     rax, 1
        mov     rdi, QWORD PTR [rsp+104]
        mov     rsi, QWORD PTR [rsp+96]
        imul    rax, r13
        lea     r10, [r15+8]
        mov     rcx, QWORD PTR [rsp+112]
        mov     rdx, QWORD PTR [rsp+120]
        imul    r10, r13
        mov     r11, QWORD PTR [rsp+88]
        lea     r9, [r14+rbx]
        sal     rax, 3
        mov     QWORD PTR [rsp+24], rax
        add     r10, r14
        pop     rax
        xor     r14d, r14d
        pop     r12
.L52:
        mov     rax, QWORD PTR [rsp+8]
        mov     r13, r9
        sub     r13, rbx
        lea     r12, [rax+r9]
        xor     eax, eax
.L51:
        movsd   xmm0, QWORD PTR [r8+rax]
        addsd   xmm0, QWORD PTR [rdi+rax]
        subsd   xmm0, QWORD PTR [rsi+rax]
        addsd   xmm0, QWORD PTR [rbp+0+rax]
        movsd   QWORD PTR [r13+0+rax], xmm0
        movsd   xmm0, QWORD PTR [rcx+rax]
        addsd   xmm0, QWORD PTR [rsi+rax]
        movsd   QWORD PTR [r9+rax], xmm0
        movsd   xmm0, QWORD PTR [rdx+rax]
        addsd   xmm0, QWORD PTR [rdi+rax]
        movsd   QWORD PTR [r12+rax], xmm0
        movsd   xmm0, QWORD PTR [r8+rax]
        subsd   xmm0, QWORD PTR [rdx+rax]
        addsd   xmm0, QWORD PTR [rcx+rax]
        addsd   xmm0, QWORD PTR [r11+rax]
        movsd   QWORD PTR [r10+rax], xmm0
        add     rax, 8
        cmp     rbx, rax
        jne     .L51
        add     r14d, 1
        add     r8, rbx
        add     rdi, rbx
        add     rsi, rbx
        add     rbp, rbx
        add     rcx, rbx
        add     r9, r15
        add     rdx, rbx
        add     r11, rbx
        add     r10, r15
        cmp     DWORD PTR [rsp], r14d
        jne     .L52
        mov     rax, QWORD PTR [rsp+56]
        mov     QWORD PTR "ws_top"[rip], rax
.L83:
        mov     rbx, QWORD PTR [rsp+216]
        mov     r13, QWORD PTR [rsp+240]
        mov     r14, QWORD PTR [rsp+248]
        mov     r15, QWORD PTR [rsp+256]
.L6:
        mov     rbp, QWORD PTR [rsp+224]
        mov     r12, QWORD PTR [rsp+232]
        add     rsp, 264
        ret
.L85:
        test    ebp, ebp
        jle     .L6
        movsxd  rsi, esi
        mov     QWORD PTR [rsp+256], r15
        mov     r15d, ebp
        movsxd  r9, r9d
        mov     rdx, rdi
        sal     r9, 3
        xor     r11d, r11d
        pxor    xmm2, xmm2
        mov     QWORD PTR [rsp+240], r13
        lea     r13, [0+rsi*8]
        lea     rsi, [0+r15*8]
        mov     eax, esi
        mov     QWORD PTR [rsp+216], rbx
        xor     ebx, ebx
        mov     QWORD PTR [rsp], rax
        lea     eax, [rsi-1]
        mov     DWORD PTR [rsp+8], eax
        and     eax, -64
        mov     QWORD PTR [rsp+248], r14
        movsxd  r14, ecx
        mov     DWORD PTR [rsp+16], eax
        cmp     esi, 64
        jnb     .L9
.L99:
        test    sil, 32
        jne     .L94
        test    sil, 16
        jne     .L95
        test    sil, 8
        jne     .L96
        test    sil, 4
        jne     .L97
        test    esi, esi
        je      .L10
        mov     BYTE PTR [rdx], 0
        test    sil, 2
        jne     .L98
.L10:
        lea     rax, [r15+r11]
        lea     rdi, [r12+r11*8]
        mov     rcx, r8
        lea     r10, [r12+rax*8]
.L19:
        movsd   xmm1, QWORD PTR [rdi]
        xor     eax, eax
.L18:
        movsd   xmm0, QWORD PTR [rcx+rax]
        mulsd   xmm0, xmm1
        addsd   xmm0, QWORD PTR [rdx+rax]
        movsd   QWORD PTR [rdx+rax], xmm0
        add     rax, 8
        cmp     rax, rsi
        jne     .L18
        add     rdi, 8
        add     rcx, r9
        cmp     r10, rdi
        jne     .L19
        add     ebx, 1
        add     rdx, r13
        add     r11, r14
        cmp     ebp, ebx
        je      .L83
        cmp     esi, 64
        jb      .L99
.L9:
        mov     rax, QWORD PTR [rsp]
        movups  XMMWORD PTR [rax-64+rdx], xmm2
        movups  XMMWORD PTR [rax-48+rdx], xmm2
        movups  XMMWORD PTR [rax-32+rdx], xmm2
        movups  XMMWORD PTR [rax-16+rdx], xmm2
        cmp     DWORD PTR [rsp+8], 64
        jb      .L10
        xor     eax, eax
.L16:
        mov     ecx, eax
        add     eax, 64
        movups  XMMWORD PTR [rdx+rcx], xmm2
        movups  XMMWORD PTR [rdx+16+rcx], xmm2
        movups  XMMWORD PTR [rdx+32+rcx], xmm2
        movups  XMMWORD PTR [rdx+48+rcx], xmm2
        cmp     eax, DWORD PTR [rsp+16]
        jb      .L16
        jmp     .L10
.L94:
        mov     eax, esi
        movups  XMMWORD PTR [rdx], xmm2
        movups  XMMWORD PTR [rdx+16], xmm2
        movups  XMMWORD PTR [rax-32+rdx], xmm2
        movups  XMMWORD PTR [rax-16+rdx], xmm2
        jmp     .L10
.L96:
        mov     eax, esi
        mov     QWORD PTR [rdx], 0
        mov     QWORD PTR [rdx-8+rax], 0
        jmp     .L10
.L95:
        mov     eax, esi
        movups  XMMWORD PTR [rdx], xmm2
        movups  XMMWORD PTR [rdx-16+rax], xmm2
        jmp     .L10
.L97:
        mov     eax, esi
        mov     DWORD PTR [rdx], 0
        mov     DWORD PTR [rdx-4+rax], 0
        jmp     .L10
.L98:
        mov     eax, esi
        xor     ecx, ecx
        mov     WORD PTR [rdx-2+rax], cx
        jmp     .L10
.L93:
        mov     QWORD PTR "ws_top"[rip], rcx
.L23:
        call    "ws_alloc.part.0"
.L92:
        mov     QWORD PTR "ws_top"[rip], rsi
        jmp     .L23
.L91:
        mov     QWORD PTR "ws_top"[rip], rdi
        jmp     .L23
.L90:
        mov     QWORD PTR "ws_top"[rip], r8
        jmp     .L23
.L89:
        mov     QWORD PTR "ws_top"[rip], r9
        jmp     .L23
.L88:
        mov     QWORD PTR "ws_top"[rip], r10
        jmp     .L23
.L86:
        mov     QWORD PTR "ws_top"[rip], rbx
        jmp     .L23
.L87:
        mov     QWORD PTR "ws_top"[rip], r11
        jmp     .L23
.LC2:
        .string "strassen: out of memory (padding)\n"
"strassen":
        sub     rsp, 104
        mov     QWORD PTR [rsp+56], rbx
        mov     ebx, DWORD PTR "n"[rip]
        mov     QWORD PTR [rsp+64], rbp
        lea     eax, [rbx-1]
        test    eax, ebx
        je      .L101
        mov     QWORD PTR [rsp+88], r14
        mov     r14d, 1
        mov     QWORD PTR [rsp+72], r12
        mov     QWORD PTR [rsp+80], r13
        mov     QWORD PTR [rsp+96], r15
        cmp     ebx, 1
        jle     .L124
.L102:
        add     r14d, r14d
        cmp     ebx, r14d
        jg      .L102
        movsxd  rax, r14d
        mov     esi, 8
        mov     QWORD PTR [rsp+32], rax
        imul    rax, rax
        mov     r15, rax
        mov     rdi, rax
        mov     QWORD PTR [rsp+40], rax
        call    "calloc"
        mov     esi, 8
        mov     rdi, r15
        mov     r12, rax
        mov     QWORD PTR [rsp+8], rax
        call    "calloc"
        mov     rdi, r15
        mov     esi, 8
        mov     rbp, rax
        mov     QWORD PTR [rsp+16], rax
        call    "calloc"
        test    rbp, rbp
        mov     QWORD PTR [rsp+24], rax
        mov     rdi, rax
        sete    al
        test    r12, r12
        sete    dl
        or      al, dl
        jne     .L107
        test    rdi, rdi
        je      .L107
.L108:
        mov     rax, QWORD PTR [rsp+32]
        mov     ebx, ebx
        mov     r12, QWORD PTR [rsp+8]
        xor     r15d, r15d
        mov     rbp, QWORD PTR [rsp+16]
        lea     r13, [0+rax*8]
        mov     rax, rbx
        sal     rbx, 3
        sal     rax, 13
        mov     QWORD PTR [rsp], rax
.L110:
        lea     rsi, "a"[r15]
        mov     rdi, r12
        mov     rdx, rbx
        add     r12, r13
        call    "memcpy"
        lea     rsi, "b"[r15]
        mov     rdi, rbp
        mov     rdx, rbx
        call    "memcpy"
        add     rbp, r13
        add     r15, 8192
        cmp     r15, QWORD PTR [rsp]
        jne     .L110
.L109:
        mov     rsi, QWORD PTR [rsp+40]
        add     rsi, 1024
        lea     rbx, [0+rsi*4]
        cmp     QWORD PTR "ws_cap"[rip], rbx
        jb      .L125
.L111:
        sub     rsp, 8
        mov     ecx, r14d
        mov     r9d, r14d
        mov     esi, r14d
        push    r14
        mov     r13, QWORD PTR [rsp+40]
        mov     r8, QWORD PTR [rsp+32]
        mov     rdx, QWORD PTR [rsp+24]
        mov     QWORD PTR "ws_top"[rip], 0
        mov     rdi, r13
        call    "strassen_rec"
        mov     eax, DWORD PTR "n"[rip]
        pop     rdx
        pop     rcx
        test    eax, eax
        jle     .L113
        mov     r12, QWORD PTR [rsp+32]
        mov     rbp, rax
        mov     ecx, OFFSET FLAT:"c"
        lea     rbx, [0+rax*8]
        sal     rbp, 13
        sal     r12, 3
        add     rbp, rcx
.L114:
        mov     rsi, r13
        mov     rdi, rcx
        mov     rdx, rbx
        add     r13, r12
        call    "memcpy"
        lea     rcx, [rax+8192]
        cmp     rcx, rbp
        jne     .L114
.L113:
        mov     rdi, QWORD PTR [rsp+8]
        call    "free"
        mov     rdi, QWORD PTR [rsp+16]
        call    "free"
        mov     rdi, QWORD PTR [rsp+24]
        mov     r12, QWORD PTR [rsp+72]
        mov     r13, QWORD PTR [rsp+80]
        mov     r14, QWORD PTR [rsp+88]
        mov     r15, QWORD PTR [rsp+96]
        mov     rbx, QWORD PTR [rsp+56]
        mov     rbp, QWORD PTR [rsp+64]
        add     rsp, 104
        jmp     "free"
.L125:
        mov     rdi, QWORD PTR "ws"[rip]
        sal     rsi, 5
        call    "realloc"
        test    rax, rax
        je      .L126
        mov     QWORD PTR "ws"[rip], rax
        mov     QWORD PTR "ws_cap"[rip], rbx
        jmp     .L111
.L101:
        movsxd  rax, ebx
        imul    rax, rax
        add     rax, 1024
        lea     rbp, [0+rax*4]
        cmp     QWORD PTR "ws_cap"[rip], rbp
        jb      .L127
.L104:
        sub     rsp, 8
        mov     r9d, 1024
        mov     r8d, OFFSET FLAT:"b"
        mov     ecx, 1024
        push    rbx
        mov     edx, OFFSET FLAT:"a"
        mov     esi, 1024
        mov     edi, OFFSET FLAT:"c"
        mov     QWORD PTR "ws_top"[rip], 0
        call    "strassen_rec"
        mov     rbx, QWORD PTR [rsp+72]
        mov     rbp, QWORD PTR [rsp+80]
        add     rsp, 120
        ret
.L127:
        sal     rax, 5
        mov     rdi, QWORD PTR "ws"[rip]
        mov     rsi, rax
        call    "realloc"
        test    rax, rax
        je      .L128
        mov     QWORD PTR "ws"[rip], rax
        mov     ebx, DWORD PTR "n"[rip]
        mov     QWORD PTR "ws_cap"[rip], rbp
        jmp     .L104
.L124:
        mov     esi, 8
        mov     edi, 1
        call    "calloc"
        mov     esi, 8
        mov     edi, 1
        mov     r15, rax
        mov     QWORD PTR [rsp+8], rax
        call    "calloc"
        mov     esi, 8
        mov     edi, 1
        mov     rbp, rax
        mov     QWORD PTR [rsp+16], rax
        call    "calloc"
        test    r15, r15
        mov     QWORD PTR [rsp+24], rax
        mov     rcx, rax
        sete    al
        test    rbp, rbp
        sete    dl
        or      al, dl
        jne     .L107
        test    rcx, rcx
        je      .L107
        mov     QWORD PTR [rsp+40], 1
        mov     QWORD PTR [rsp+32], 1
        cmp     ebx, 1
        jne     .L109
        jmp     .L108
.L128:
        mov     rdi, rbp
        mov     QWORD PTR [rsp+72], r12
        mov     QWORD PTR [rsp+80], r13
        mov     QWORD PTR [rsp+88], r14
        mov     QWORD PTR [rsp+96], r15
        call    "ws_ensure.part.0"
.L107:
        mov     edi, OFFSET FLAT:.LC2
        mov     edx, 34
        mov     esi, 1
        mov     rcx, QWORD PTR "stderr"[rip]
        call    "fwrite"
        mov     edi, 1
        call    "exit"
.L126:
        mov     rdi, rbx
        call    "ws_ensure.part.0"
"n":
        .zero   4
