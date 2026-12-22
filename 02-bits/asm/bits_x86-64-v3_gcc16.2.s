"bswap32":
        mov     eax, edi
        bswap   eax
        ret
"is_pow2":
        blsr    rax, rdi
        sete    dl
        xor     eax, eax
        test    rdi, rdi
        setne   al
        and     eax, edx
        ret
"parity32":
        mov     edx, edi
        shr     edx, 16
        xor     edx, edi
        mov     eax, edx
        shr     eax, 8
        xor     eax, edx
        mov     edx, eax
        shr     edx, 4
        xor     edx, eax
        mov     eax, 27030
        and     edx, 15
        shrx    eax, eax, edx
        and     eax, 1
        ret
"popcount32":
        xor     eax, eax
        popcnt  eax, edi
        ret
"ctz32":
        xor     eax, eax
        tzcnt   eax, edi
        and     eax, 31
        ret
"clz32":
        xor     eax, eax
        cmp     edi, 65535
        setbe   al
        xor     ecx, ecx
        sal     eax, 4
        shlx    edi, edi, eax
        cmp     edi, 16777215
        setbe   cl
        sal     ecx, 3
        or      eax, ecx
        shlx    edi, edi, ecx
        mov     edx, eax
        xor     eax, eax
        cmp     edi, 268435455
        setbe   al
        sal     eax, 2
        shlx    edi, edi, eax
        or      edx, eax
        xor     eax, eax
        cmp     edi, 1073741823
        setbe   al
        add     eax, eax
        or      edx, eax
        shlx    eax, edi, eax
        not     eax
        shr     eax, 31
        or      eax, edx
        ret
"next_pow2":
        cmp     rdi, 1
        adc     rdi, -1
        mov     rdx, rdi
        shr     rdx
        or      rdx, rdi
        mov     rax, rdx
        shr     rax, 2
        or      rax, rdx
        mov     rdx, rax
        shr     rdx, 4
        or      rdx, rax
        mov     rax, rdx
        shr     rax, 8
        or      rax, rdx
        mov     rdx, rax
        shr     rdx, 16
        or      rdx, rax
        mov     rax, rdx
        shr     rax, 32
        or      rax, rdx
        add     rax, 1
        ret
"sign_extend":
        mov     eax, 64
        sub     eax, esi
        shlx    rdi, rdi, rax
        sarx    rax, rdi, rax
        ret
"sat_add32":
        movsxd  rax, edi
        movsxd  rsi, esi
        mov     edx, 2147483647
        add     rax, rsi
        cmp     rax, rdx
        cmovg   rax, rdx
        mov     rdx, -2147483648
        cmp     rax, rdx
        cmovl   rax, rdx
        ret
"is_pow2_branchy":
        test    rdi, rdi
        jne     .L19
        jmp     .L15
.L14:
        test    dil, 1
        jne     .L15
        shr     rdi
.L19:
        cmp     rdi, 1
        jne     .L14
        mov     eax, 1
        ret
.L15:
        xor     eax, eax
        ret
"sat_add32_branchy":
        movsxd  rdi, edi
        movsxd  rsi, esi
        mov     eax, 2147483647
        add     rdi, rsi
        cmp     rdi, 2147483647
        jg      .L20
        cmp     rdi, -2147483648
        mov     eax, -2147483648
        cmovge  eax, edi
.L20:
        ret
