"bswap32":
        mov     eax, edi
        bswap   eax
        ret
"is_pow2":
        lea     rax, [rdi-1]
        test    rax, rdi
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
        mov     ecx, eax
        shr     ecx, 4
        xor     ecx, eax
        mov     eax, 27030
        and     ecx, 15
        shr     eax, cl
        and     eax, 1
        ret
"popcount32":
        mov     eax, edi
        shr     eax
        and     eax, 1431655765
        sub     edi, eax
        mov     edx, edi
        shr     edi, 2
        and     edx, 858993459
        and     edi, 858993459
        add     edx, edi
        mov     eax, edx
        shr     eax, 4
        add     eax, edx
        and     eax, 252645135
        imul    eax, eax, 16843009
        shr     eax, 24
        ret
"ctz32":
        xor     eax, eax
        xor     edx, edx
        rep bsf eax, edi
        test    edi, edi
        cmove   eax, edx
        ret
"clz32":
        xor     eax, eax
        cmp     edi, 65535
        setbe   al
        sal     eax, 4
        mov     ecx, eax
        sal     edi, cl
        xor     ecx, ecx
        cmp     edi, 16777215
        setbe   cl
        sal     ecx, 3
        sal     edi, cl
        or      eax, ecx
        xor     ecx, ecx
        cmp     edi, 268435455
        setbe   cl
        sal     ecx, 2
        sal     edi, cl
        or      eax, ecx
        xor     ecx, ecx
        cmp     edi, 1073741823
        setbe   cl
        add     ecx, ecx
        or      eax, ecx
        mov     edx, eax
        mov     eax, edi
        sal     eax, cl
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
        mov     ecx, 64
        sub     ecx, esi
        sal     rdi, cl
        mov     rax, rdi
        sar     rax, cl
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
