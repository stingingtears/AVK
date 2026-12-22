bswap32:
        mov     eax, edi
        bswap   eax
        ret

is_pow2:
        lea     rcx, [rdi - 1]
        xor     rdi, rcx
        xor     eax, eax
        cmp     rdi, rcx
        seta    al
        ret

parity32:
        mov     eax, edi
        shr     eax, 16
        xor     eax, edi
        mov     ecx, eax
        shr     ecx, 8
        xor     ecx, eax
        mov     edx, ecx
        shr     edx, 4
        xor     edx, ecx
        and     edx, 15
        mov     ecx, 27030
        xor     eax, eax
        bt      ecx, edx
        setb    al
        ret

popcount32:
        mov     eax, edi
        shr     eax
        and     eax, 1431655765
        sub     edi, eax
        mov     eax, edi
        and     eax, 858993459
        shr     edi, 2
        and     edi, 858993459
        add     edi, eax
        mov     eax, edi
        shr     eax, 4
        add     eax, edi
        and     eax, 252645135
        imul    eax, eax, 16843009
        shr     eax, 24
        ret

ctz32:
        test    edi, edi
        je      .LBB4_1
        rep       bsf eax, edi
        ret
.LBB4_1:
        xor     eax, eax
        ret

clz32:
        xor     eax, eax
        cmp     edi, 65536
        setb    al
        shl     eax, 4
        mov     ecx, eax
        shl     edi, cl
        xor     edx, edx
        cmp     edi, 16777216
        setb    dl
        lea     ecx, [8*rdx]
        shl     edi, cl
        xor     esi, esi
        cmp     edi, 268435456
        setb    sil
        lea     ecx, [4*rsi]
        shl     edi, cl
        xor     r8d, r8d
        cmp     edi, 1073741824
        setb    r8b
        lea     ecx, [r8 + r8]
        shl     edi, cl
        not     edi
        shr     edi, 31
        or      edi, eax
        lea     eax, [rdi + 8*rdx]
        lea     eax, [rax + 4*rsi]
        lea     eax, [rax + 2*r8]
        ret

next_pow2:
        cmp     rdi, 1
        adc     rdi, -1
        mov     rax, rdi
        shr     rax
        or      rax, rdi
        mov     rcx, rax
        shr     rcx, 2
        or      rcx, rax
        mov     rax, rcx
        shr     rax, 4
        or      rax, rcx
        mov     rcx, rax
        shr     rcx, 8
        or      rcx, rax
        mov     rdx, rcx
        shr     rdx, 16
        or      rdx, rcx
        mov     rax, rdx
        shr     rax, 32
        or      rax, rdx
        inc     rax
        ret

sign_extend:
        mov     ecx, esi
        mov     rax, rdi
        neg     cl
        shl     rax, cl
        sar     rax, cl
        ret

sat_add32:
        lea     eax, [rdi + rsi]
        sar     eax, 31
        add     eax, -2147483648
        add     edi, esi
        cmovno  eax, edi
        ret

is_pow2_branchy:
        xor     eax, eax
        test    rdi, rdi
        je      .LBB9_5
        cmp     rdi, 1
        jne     .LBB9_4
.LBB9_2:
        mov     eax, 1
        ret
.LBB9_3:
        mov     rcx, rdi
        shr     rcx
        cmp     rdi, 3
        mov     rdi, rcx
        jb      .LBB9_2
.LBB9_4:
        test    dil, 1
        je      .LBB9_3
.LBB9_5:
        ret

sat_add32_branchy:
        lea     eax, [rdi + rsi]
        sar     eax, 31
        add     eax, -2147483648
        add     edi, esi
        cmovno  eax, edi
        ret

