	.file	"v5_restrict.c"
	.intel_syntax noprefix
	.text
.Ltext0:
	.cfi_sections	.debug_frame
	.file 0 "C:/Users/serge/OneDrive/\320\224\320\276\320\272\321\203\320\274\320\265\320\275\321\202\321\213/\320\237\321\200\320\276\320\265\320\272\321\202 \320\277\320\276 \321\203\320\274\320\276\320\273\321\207\320\260\320\275\320\270\321\216/05-profiling" "steps/v5_restrict.c"
	.p2align 4
	.def	"step";	.scl	3;	.type	32;	.endef
	.seh_proc	"step"
"step":
.LVL0:
.LFB27:
	.file 1 "steps/v5_restrict.c"
	.loc 1 82 54 view -0
	.cfi_startproc
	.loc 1 82 54 is_stmt 0 view .LVU1
	push	r15
	.seh_pushreg	r15
	.cfi_def_cfa_offset 16
	.cfi_offset 15, -16
	push	r14
	.seh_pushreg	r14
	.cfi_def_cfa_offset 24
	.cfi_offset 14, -24
	push	r13
	.seh_pushreg	r13
	.cfi_def_cfa_offset 32
	.cfi_offset 13, -32
	push	r12
	.seh_pushreg	r12
	.cfi_def_cfa_offset 40
	.cfi_offset 12, -40
	push	rbp
	.seh_pushreg	rbp
	.cfi_def_cfa_offset 48
	.cfi_offset 6, -48
	push	rdi
	.seh_pushreg	rdi
	.cfi_def_cfa_offset 56
	.cfi_offset 5, -56
	push	rsi
	.seh_pushreg	rsi
	.cfi_def_cfa_offset 64
	.cfi_offset 4, -64
	push	rbx
	.seh_pushreg	rbx
	.cfi_def_cfa_offset 72
	.cfi_offset 3, -72
	sub	rsp, 120
	.seh_stackalloc	120
	.cfi_def_cfa_offset 192
	movaps	XMMWORD PTR 48[rsp], xmm6
	.seh_savexmm	xmm6, 48
	movaps	XMMWORD PTR 64[rsp], xmm7
	.seh_savexmm	xmm7, 64
	movaps	XMMWORD PTR 80[rsp], xmm8
	.seh_savexmm	xmm8, 80
	movaps	XMMWORD PTR 96[rsp], xmm9
	.seh_savexmm	xmm9, 96
	.cfi_offset 23, -144
	.cfi_offset 24, -128
	.cfi_offset 25, -112
	.cfi_offset 26, -96
	.seh_endprologue
	.loc 1 83 5 is_stmt 1 view .LVU2
.LBB5:
	.loc 1 83 10 view .LVU3
.LVL1:
	.loc 1 83 23 discriminator 2 view .LVU4
	.loc 1 83 27 is_stmt 0 discriminator 2 view .LVU5
	lea	eax, -1[r9]
.LBE5:
	.loc 1 82 54 view .LVU6
	mov	QWORD PTR 192[rsp], rcx
	mov	QWORD PTR 208[rsp], r8
.LBB13:
	.loc 1 83 27 discriminator 2 view .LVU7
	mov	DWORD PTR 16[rsp], eax
	.loc 1 83 23 discriminator 2 view .LVU8
	cmp	eax, 1
	jle	.L1
.LBB6:
.LBB7:
	.loc 1 85 36 view .LVU9
	mov	eax, r9d
.LBE7:
.LBE6:
	.loc 1 83 14 view .LVU10
	mov	DWORD PTR 4[rsp], 1
	movss	xmm2, DWORD PTR .LC0[rip]
	lea	r14, 0[0+rax*4]
.LBB11:
.LBB8:
	.loc 1 85 36 view .LVU11
	mov	QWORD PTR 24[rsp], rax
	movss	xmm3, DWORD PTR .LC0[rip]
	mov	QWORD PTR 8[rsp], rax
	lea	eax, -3[r9]
	lea	rcx, [r14+r8]
.LVL2:
	.loc 1 85 36 view .LVU12
	shufps	xmm2, xmm2, 0
	mov	DWORD PTR 32[rsp], eax
	lea	eax, -2[r9]
	mov	r8d, 4
.LVL3:
	.loc 1 85 36 view .LVU13
	lea	r15, [rdx+r14]
	mov	DWORD PTR 36[rsp], eax
	shr	eax, 2
	sub	r8, r14
	mov	rdx, QWORD PTR 192[rsp]
.LVL4:
	.loc 1 85 36 view .LVU14
	mov	r13d, eax
	sal	eax, 2
	mov	QWORD PTR 40[rsp], r8
	mov	DWORD PTR 20[rsp], eax
	add	rdx, r14
	sal	r13, 4
.LVL5:
	.p2align 4
	.p2align 3
.L3:
	.loc 1 85 36 view .LVU15
.LBE8:
	.loc 1 84 27 is_stmt 1 discriminator 2 view .LVU16
	cmp	DWORD PTR 32[rsp], 2
	jbe	.L10
	mov	rax, QWORD PTR 40[rsp]
	lea	r12, 4[rdx]
	lea	rbp, 4[rcx]
	lea	rdi, 8[rdx]
	lea	rsi, 8[rcx]
	lea	rbx, [rdx+rax]
	lea	r11, [rcx+rax]
	.loc 1 84 27 is_stmt 0 discriminator 32770 view .LVU17
	xor	eax, eax
	lea	r10, 4[r14+rdx]
	lea	r9, 4[r14+rcx]
	lea	r8, 4[r15]
.LVL6:
	.p2align 4
	.p2align 3
.L6:
.LBB9:
	.loc 1 85 13 is_stmt 1 view .LVU18
	.loc 1 87 13 view .LVU19
	.loc 1 87 19 is_stmt 0 discriminator 66560 view .LVU20
	movups	xmm5, XMMWORD PTR 0[rbp+rax]
.LVL7:
	.loc 1 88 13 is_stmt 1 view .LVU21
	.loc 1 89 13 view .LVU22
	.loc 1 90 13 view .LVU23
	.loc 1 91 13 view .LVU24
	.loc 1 93 13 view .LVU25
	.loc 1 94 13 view .LVU26
	.loc 1 95 13 view .LVU27
	.loc 1 96 13 view .LVU28
	.loc 1 97 13 view .LVU29
	.loc 1 88 19 is_stmt 0 discriminator 66560 view .LVU30
	movups	xmm0, XMMWORD PTR [rcx+rax]
	.loc 1 97 19 discriminator 66560 view .LVU31
	movups	xmm4, XMMWORD PTR [r12+rax]
.LVL8:
	.loc 1 99 13 is_stmt 1 view .LVU32
	.loc 1 100 28 is_stmt 0 discriminator 66560 view .LVU33
	movups	xmm1, XMMWORD PTR [rdx+rax]
	.loc 1 93 35 discriminator 66560 view .LVU34
	addps	xmm0, xmm5
	.loc 1 101 28 discriminator 66560 view .LVU35
	movups	xmm6, XMMWORD PTR [rdi+rax]
	.loc 1 100 36 discriminator 66560 view .LVU36
	subps	xmm1, xmm4
	.loc 1 101 36 discriminator 66560 view .LVU37
	subps	xmm6, xmm4
	.loc 1 93 19 discriminator 66560 view .LVU38
	mulps	xmm0, xmm2
	.loc 1 100 22 discriminator 66560 view .LVU39
	mulps	xmm0, xmm1
	.loc 1 89 19 discriminator 66560 view .LVU40
	movups	xmm1, XMMWORD PTR [rsi+rax]
	.loc 1 94 35 discriminator 66560 view .LVU41
	addps	xmm1, xmm5
	.loc 1 94 19 discriminator 66560 view .LVU42
	mulps	xmm1, xmm2
	.loc 1 100 17 discriminator 66560 view .LVU43
	addps	xmm0, xmm4
	.loc 1 101 22 discriminator 66560 view .LVU44
	mulps	xmm1, xmm6
	.loc 1 102 28 discriminator 66560 view .LVU45
	movups	xmm6, XMMWORD PTR [rbx+rax]
	.loc 1 102 44 discriminator 66560 view .LVU46
	subps	xmm6, xmm4
	.loc 1 101 17 discriminator 66560 view .LVU47
	addps	xmm0, xmm1
	.loc 1 90 19 discriminator 66560 view .LVU48
	movups	xmm1, XMMWORD PTR [r11+rax]
	.loc 1 95 35 discriminator 66560 view .LVU49
	addps	xmm1, xmm5
	.loc 1 95 19 discriminator 66560 view .LVU50
	mulps	xmm1, xmm2
	.loc 1 102 22 discriminator 66560 view .LVU51
	mulps	xmm1, xmm6
	.loc 1 102 17 discriminator 66560 view .LVU52
	addps	xmm0, xmm1
	.loc 1 96 35 discriminator 66560 view .LVU53
	movups	xmm1, XMMWORD PTR [r9+rax]
	addps	xmm1, xmm5
	.loc 1 103 28 discriminator 66560 view .LVU54
	movups	xmm5, XMMWORD PTR [r10+rax]
	.loc 1 103 44 discriminator 66560 view .LVU55
	subps	xmm5, xmm4
	.loc 1 96 19 discriminator 66560 view .LVU56
	mulps	xmm1, xmm2
	.loc 1 103 22 discriminator 66560 view .LVU57
	mulps	xmm1, xmm5
	.loc 1 103 17 discriminator 66560 view .LVU58
	addps	xmm0, xmm1
	.loc 1 99 21 discriminator 66560 view .LVU59
	movups	XMMWORD PTR [r8+rax], xmm0
	.loc 1 99 21 discriminator 66560 view .LVU60
.LBE9:
	.loc 1 84 37 is_stmt 1 discriminator 1 view .LVU61
	.loc 1 84 27 discriminator 2 view .LVU62
	add	rax, 16
	cmp	rax, r13
	jne	.L6
	mov	esi, DWORD PTR 36[rsp]
	lea	r9, [r14+rcx]
	lea	r8, [r14+rdx]
	cmp	DWORD PTR 20[rsp], esi
	je	.L4
	mov	eax, DWORD PTR 20[rsp]
	add	eax, 1
.LVL9:
.L8:
	.loc 1 84 27 is_stmt 0 discriminator 2 view .LVU63
	mov	rbx, QWORD PTR 8[rsp]
	mov	rdi, QWORD PTR 192[rsp]
	mov	r11, rcx
	mov	r10, rdx
	mov	rsi, QWORD PTR 208[rsp]
	sub	r11, r14
	sub	r10, r14
	lea	r8, [rbx+rax]
	mov	ebx, DWORD PTR 16[rsp]
	lea	r9, -1[r8]
	movss	xmm5, DWORD PTR [rdi+r8*4]
	movss	xmm4, DWORD PTR [rsi+r8*4]
	lea	r8, [r14+rdx]
	movss	xmm7, DWORD PTR [rdi+r9*4]
	movss	xmm0, DWORD PTR [rsi+r9*4]
	lea	r9, [r14+rcx]
.L5:
.LVL10:
.LBB10:
	.loc 1 85 13 is_stmt 1 view .LVU64
	.loc 1 87 13 view .LVU65
	.loc 1 88 13 view .LVU66
	.loc 1 89 13 view .LVU67
	.loc 1 93 35 is_stmt 0 discriminator 32768 view .LVU68
	addss	xmm0, xmm4
.LVL11:
	.loc 1 95 35 discriminator 32768 view .LVU69
	movss	xmm1, DWORD PTR [r11+rax*4]
	.loc 1 100 36 discriminator 32768 view .LVU70
	subss	xmm7, xmm5
	.loc 1 102 44 discriminator 32768 view .LVU71
	movss	xmm8, DWORD PTR [r10+rax*4]
	.loc 1 89 19 discriminator 32768 view .LVU72
	movss	xmm6, DWORD PTR 4[rcx+rax*4]
.LVL12:
	.loc 1 90 13 is_stmt 1 view .LVU73
	.loc 1 91 13 view .LVU74
	.loc 1 93 13 view .LVU75
	.loc 1 94 13 view .LVU76
	.loc 1 95 13 view .LVU77
	.loc 1 96 13 view .LVU78
	.loc 1 97 13 view .LVU79
	.loc 1 99 13 view .LVU80
	.loc 1 95 35 is_stmt 0 discriminator 32768 view .LVU81
	addss	xmm1, xmm4
	.loc 1 93 19 discriminator 32768 view .LVU82
	mulss	xmm0, xmm3
	.loc 1 95 19 discriminator 32768 view .LVU83
	mulss	xmm1, xmm3
	.loc 1 100 22 discriminator 32768 view .LVU84
	mulss	xmm0, xmm7
	movaps	xmm7, xmm5
	.loc 1 102 44 discriminator 32768 view .LVU85
	subss	xmm8, xmm7
	.loc 1 102 22 discriminator 32768 view .LVU86
	mulss	xmm1, xmm8
	.loc 1 94 35 discriminator 32768 view .LVU87
	movaps	xmm8, xmm4
	addss	xmm8, xmm6
	.loc 1 100 17 discriminator 32768 view .LVU88
	addss	xmm0, xmm5
	.loc 1 101 28 discriminator 32768 view .LVU89
	movss	xmm5, DWORD PTR 4[rdx+rax*4]
.LVL13:
	.loc 1 101 36 discriminator 32768 view .LVU90
	movaps	xmm9, xmm5
	.loc 1 94 19 discriminator 32768 view .LVU91
	mulss	xmm8, xmm3
	.loc 1 101 36 discriminator 32768 view .LVU92
	subss	xmm9, xmm7
	.loc 1 101 22 discriminator 32768 view .LVU93
	mulss	xmm8, xmm9
	.loc 1 101 17 discriminator 32768 view .LVU94
	addss	xmm0, xmm8
	.loc 1 103 44 discriminator 32768 view .LVU95
	movss	xmm8, DWORD PTR [r8+rax*4]
	subss	xmm8, xmm7
	.loc 1 102 17 discriminator 32768 view .LVU96
	addss	xmm0, xmm1
	.loc 1 96 35 discriminator 32768 view .LVU97
	movss	xmm1, DWORD PTR [r9+rax*4]
	addss	xmm1, xmm4
	.loc 1 96 19 discriminator 32768 view .LVU98
	mulss	xmm1, xmm3
	.loc 1 103 22 discriminator 32768 view .LVU99
	mulss	xmm1, xmm8
	.loc 1 103 17 discriminator 32768 view .LVU100
	addss	xmm0, xmm1
	.loc 1 99 21 discriminator 32768 view .LVU101
	movss	DWORD PTR [r15+rax*4], xmm0
.LBE10:
	.loc 1 84 37 is_stmt 1 discriminator 1 view .LVU102
.LVL14:
	.loc 1 84 27 discriminator 2 view .LVU103
	.loc 1 84 27 is_stmt 0 discriminator 32770 view .LVU104
	add	rax, 1
.LVL15:
	.loc 1 84 27 discriminator 32770 view .LVU105
	movaps	xmm0, xmm4
	cmp	ebx, eax
	jle	.L4
	movaps	xmm4, xmm6
.LVL16:
	.loc 1 84 27 discriminator 32770 view .LVU106
	jmp	.L5
.LVL17:
	.p2align 4,,10
	.p2align 3
.L4:
	.loc 1 84 27 discriminator 32770 view .LVU107
.LBE11:
	.loc 1 83 33 is_stmt 1 discriminator 1 view .LVU108
	add	DWORD PTR 4[rsp], 1
.LVL18:
	.loc 1 83 23 is_stmt 0 discriminator 2 view .LVU109
	mov	rdi, QWORD PTR 24[rsp]
	mov	rcx, r9
	mov	rdx, r8
	add	QWORD PTR 8[rsp], rdi
	.loc 1 83 33 discriminator 1 view .LVU110
	mov	eax, DWORD PTR 4[rsp]
.LVL19:
	.loc 1 83 23 is_stmt 1 discriminator 2 view .LVU111
	add	r15, r14
	cmp	eax, DWORD PTR 16[rsp]
	jne	.L3
.LVL20:
.L1:
	.loc 1 83 23 is_stmt 0 discriminator 2 view .LVU112
.LBE13:
	.loc 1 106 1 view .LVU113
	movaps	xmm6, XMMWORD PTR 48[rsp]
	movaps	xmm7, XMMWORD PTR 64[rsp]
	movaps	xmm8, XMMWORD PTR 80[rsp]
	movaps	xmm9, XMMWORD PTR 96[rsp]
	add	rsp, 120
	.cfi_remember_state
	.cfi_restore 26
	.cfi_restore 25
	.cfi_restore 24
	.cfi_restore 23
	.cfi_def_cfa_offset 72
	pop	rbx
	.cfi_restore 3
	.cfi_def_cfa_offset 64
	pop	rsi
	.cfi_restore 4
	.cfi_def_cfa_offset 56
	pop	rdi
	.cfi_restore 5
	.cfi_def_cfa_offset 48
	pop	rbp
	.cfi_restore 6
	.cfi_def_cfa_offset 40
	pop	r12
	.cfi_restore 12
	.cfi_def_cfa_offset 32
	pop	r13
	.cfi_restore 13
	.cfi_def_cfa_offset 24
	pop	r14
	.cfi_restore 14
	.cfi_def_cfa_offset 16
	pop	r15
	.cfi_restore 15
	.cfi_def_cfa_offset 8
	ret
.LVL21:
	.p2align 4,,10
	.p2align 3
.L10:
	.cfi_restore_state
.LBB14:
.LBB12:
	.loc 1 84 18 view .LVU114
	mov	eax, 1
	jmp	.L8
.LBE12:
.LBE14:
	.cfi_endproc
.LFE27:
	.seh_endproc
	.p2align 4
	.def	"total_heat";	.scl	3;	.type	32;	.endef
	.seh_proc	"total_heat"
"total_heat":
.LVL22:
.LFB28:
	.loc 1 110 49 is_stmt 1 view -0
	.cfi_startproc
	.loc 1 110 49 is_stmt 0 view .LVU116
	.seh_endprologue
	.loc 1 111 5 is_stmt 1 view .LVU117
	.loc 1 113 5 view .LVU118
.LBB15:
	.loc 1 113 10 view .LVU119
.LVL23:
	.loc 1 113 23 discriminator 2 view .LVU120
	.loc 1 113 27 is_stmt 0 discriminator 2 view .LVU121
	lea	r8d, -1[rdx]
.LBE15:
	.loc 1 110 49 view .LVU122
	mov	rax, rcx
.LBB19:
	.loc 1 113 23 discriminator 2 view .LVU123
	cmp	r8d, 1
	jle	.L20
.LBB16:
	.loc 1 115 44 view .LVU124
	mov	edx, edx
	.loc 1 115 44 view .LVU125
	mov	r11d, r8d
.LBE16:
.LBE19:
	.loc 1 111 12 view .LVU126
	pxor	xmm0, xmm0
.LBB20:
.LBB17:
	.loc 1 115 44 view .LVU127
	mov	r9d, 1
	lea	rcx, 0[0+rdx*4]
.LVL24:
	.loc 1 115 44 view .LVU128
	lea	r10, 4[rax+rcx]
.LVL25:
	.p2align 4
	.p2align 3
.L18:
	.loc 1 114 27 is_stmt 1 discriminator 2 view .LVU129
.LBE17:
.LBE20:
	.loc 1 110 49 is_stmt 0 view .LVU130
	mov	rdx, r10
.LBB21:
.LBB18:
	.loc 1 114 18 view .LVU131
	mov	eax, 1
.LVL26:
	.loc 1 114 18 view .LVU132
	.p2align 5
	.p2align 4
	.p2align 3
.L19:
.LVL27:
	.loc 1 115 13 is_stmt 1 view .LVU133
	.loc 1 115 22 is_stmt 0 view .LVU134
	pxor	xmm1, xmm1
	.loc 1 114 37 discriminator 1 view .LVU135
	add	eax, 1
.LVL28:
	.loc 1 115 22 view .LVU136
	cvtss2sd	xmm1, DWORD PTR [rdx]
	.loc 1 114 27 discriminator 2 view .LVU137
	add	rdx, rcx
	.loc 1 115 19 view .LVU138
	addsd	xmm0, xmm1
.LVL29:
	.loc 1 114 37 is_stmt 1 discriminator 1 view .LVU139
	.loc 1 114 27 discriminator 2 view .LVU140
	cmp	eax, r8d
	jne	.L19
.LBE18:
	.loc 1 113 33 discriminator 1 view .LVU141
.LVL30:
	.loc 1 113 23 discriminator 2 view .LVU142
	add	r9, 1
.LVL31:
	.loc 1 113 23 is_stmt 0 discriminator 2 view .LVU143
	add	r10, 4
	cmp	r9, r11
	jne	.L18
.LBE21:
	.loc 1 118 1 view .LVU144
	ret
.LVL32:
.L20:
	.loc 1 111 12 view .LVU145
	pxor	xmm0, xmm0
	.loc 1 117 5 is_stmt 1 view .LVU146
	.loc 1 118 1 is_stmt 0 view .LVU147
	ret
	.cfi_endproc
.LFE28:
	.seh_endproc
	.p2align 4
	.def	"max_temp";	.scl	3;	.type	32;	.endef
	.seh_proc	"max_temp"
"max_temp":
.LVL33:
.LFB29:
	.loc 1 122 46 is_stmt 1 view -0
	.cfi_startproc
	.loc 1 122 46 is_stmt 0 view .LVU149
	.seh_endprologue
	.loc 1 123 5 is_stmt 1 view .LVU150
	.loc 1 125 5 view .LVU151
.LBB22:
	.loc 1 125 10 view .LVU152
.LVL34:
	.loc 1 125 23 discriminator 2 view .LVU153
	.loc 1 125 27 is_stmt 0 discriminator 2 view .LVU154
	lea	r8d, -1[rdx]
.LBE22:
	.loc 1 122 46 view .LVU155
	mov	rax, rcx
.LBB29:
	.loc 1 125 23 discriminator 2 view .LVU156
	cmp	r8d, 1
	jle	.L26
.LBB23:
.LBB24:
	.loc 1 127 37 view .LVU157
	mov	edx, edx
	.loc 1 127 37 view .LVU158
	mov	r11d, r8d
.LBE24:
.LBE23:
.LBE29:
	.loc 1 123 11 view .LVU159
	pxor	xmm0, xmm0
.LBB30:
.LBB27:
.LBB25:
	.loc 1 127 37 view .LVU160
	mov	r9d, 1
	lea	rcx, 0[0+rdx*4]
.LVL35:
	.loc 1 127 37 view .LVU161
	lea	r10, 4[rax+rcx]
.LVL36:
	.p2align 4
	.p2align 3
.L24:
	.loc 1 127 37 view .LVU162
.LBE25:
	.loc 1 126 27 is_stmt 1 discriminator 2 view .LVU163
.LBE27:
.LBE30:
	.loc 1 122 46 is_stmt 0 view .LVU164
	mov	rdx, r10
.LBB31:
.LBB28:
	.loc 1 126 18 view .LVU165
	mov	eax, 1
.LVL37:
	.loc 1 126 18 view .LVU166
	.p2align 5
	.p2align 4
	.p2align 3
.L25:
.LVL38:
.LBB26:
	.loc 1 127 13 is_stmt 1 view .LVU167
	.loc 1 127 19 is_stmt 0 view .LVU168
	movss	xmm1, DWORD PTR [rdx]
.LVL39:
	.loc 1 128 13 is_stmt 1 view .LVU169
.LBE26:
	.loc 1 126 37 is_stmt 0 discriminator 1 view .LVU170
	add	eax, 1
.LVL40:
	.loc 1 126 27 discriminator 2 view .LVU171
	add	rdx, rcx
	maxss	xmm1, xmm0
.LVL41:
	.loc 1 126 27 discriminator 2 view .LVU172
	movaps	xmm0, xmm1
.LVL42:
	.loc 1 126 37 is_stmt 1 discriminator 1 view .LVU173
	.loc 1 126 27 discriminator 2 view .LVU174
	cmp	eax, r8d
	jne	.L25
.LBE28:
	.loc 1 125 33 discriminator 1 view .LVU175
.LVL43:
	.loc 1 125 23 discriminator 2 view .LVU176
	add	r9, 1
.LVL44:
	.loc 1 125 23 is_stmt 0 discriminator 2 view .LVU177
	add	r10, 4
	cmp	r9, r11
	jne	.L24
.LBE31:
	.loc 1 133 1 view .LVU178
	ret
.LVL45:
.L26:
	.loc 1 123 11 view .LVU179
	pxor	xmm0, xmm0
	.loc 1 132 5 is_stmt 1 view .LVU180
	.loc 1 133 1 is_stmt 0 view .LVU181
	ret
	.cfi_endproc
.LFE29:
	.seh_endproc
	.section .rdata,"dr"
	.align 8
.LC4:
	.ascii "usage: %s [--n N] [--steps S] [--out FILE]\12\0"
	.align 8
.LC5:
	.ascii "  --n N       \321\200\320\260\320\267\320\274\320\265\321\200 \321\201\320\265\321\202\320\272\320\270, %d..%d (\320\277\320\276 \321\203\320\274\320\276\320\273\321\207\320\260\320\275\320\270\321\216 512)\12\0"
	.align 8
.LC6:
	.ascii "  --steps S   \321\207\320\270\321\201\320\273\320\276 \321\210\320\260\320\263\320\276\320\262, %d..%d (\320\277\320\276 \321\203\320\274\320\276\320\273\321\207\320\260\320\275\320\270\321\216 100)\12\0"
	.align 8
.LC7:
	.ascii "  --out FILE  \320\267\320\260\320\277\320\270\321\201\320\260\321\202\321\214 \321\200\320\265\320\267\321\203\320\273\321\214\321\202\320\260\321\202 \320\262 \321\204\320\260\320\271\320\273\12\0"
	.align 8
.LC8:
	.ascii "  -h, --help  \320\277\320\276\320\272\320\260\320\267\320\260\321\202\321\214 \321\215\321\202\321\203 \321\201\320\277\321\200\320\260\320\262\320\272\321\203\12\0"
	.text
	.p2align 4
	.def	"usage";	.scl	3;	.type	32;	.endef
	.seh_proc	"usage"
"usage":
.LVL46:
.LFB32:
	.loc 1 178 46 is_stmt 1 view -0
	.cfi_startproc
	.loc 1 178 46 is_stmt 0 view .LVU183
	push	rbx
	.seh_pushreg	rbx
	.cfi_def_cfa_offset 16
	.cfi_offset 3, -16
	sub	rsp, 32
	.seh_stackalloc	32
	.cfi_def_cfa_offset 48
	.seh_endprologue
	.loc 1 179 5 is_stmt 1 view .LVU184
	.loc 1 178 46 is_stmt 0 view .LVU185
	mov	rbx, rcx
	mov	r8, rdx
	.loc 1 179 5 view .LVU186
	lea	rdx, .LC4[rip]
.LVL47:
	.loc 1 179 5 view .LVU187
	call	__mingw_fprintf
.LVL48:
	.loc 1 180 5 is_stmt 1 view .LVU188
	mov	rcx, rbx
	mov	r9d, 4096
	mov	r8d, 8
	lea	rdx, .LC5[rip]
	call	__mingw_fprintf
.LVL49:
	.loc 1 182 5 view .LVU189
	mov	rcx, rbx
	mov	r9d, 100000
	mov	r8d, 10
	lea	rdx, .LC6[rip]
	call	__mingw_fprintf
.LVL50:
	.loc 1 184 5 view .LVU190
	mov	r9, rbx
	mov	r8d, 62
	mov	edx, 1
	lea	rcx, .LC7[rip]
	call	"fwrite"
.LVL51:
	.loc 1 185 5 view .LVU191
	mov	r9, rbx
	mov	r8d, 53
	mov	edx, 1
	lea	rcx, .LC8[rip]
	.loc 1 186 1 is_stmt 0 view .LVU192
	add	rsp, 32
	.cfi_def_cfa_offset 16
	pop	rbx
	.cfi_restore 3
	.cfi_def_cfa_offset 8
.LVL52:
	.loc 1 185 5 view .LVU193
	jmp	"fwrite"
.LVL53:
	.loc 1 185 5 view .LVU194
	.cfi_endproc
.LFE32:
	.seh_endproc
	.p2align 4
	.def	"parse_int";	.scl	3;	.type	32;	.endef
	.seh_proc	"parse_int"
"parse_int":
.LVL54:
.LFB33:
	.loc 1 188 52 is_stmt 1 view -0
	.cfi_startproc
	.loc 1 188 52 is_stmt 0 view .LVU196
	push	rbp
	.seh_pushreg	rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	push	rdi
	.seh_pushreg	rdi
	.cfi_def_cfa_offset 24
	.cfi_offset 5, -24
	push	rsi
	.seh_pushreg	rsi
	.cfi_def_cfa_offset 32
	.cfi_offset 4, -32
	push	rbx
	.seh_pushreg	rbx
	.cfi_def_cfa_offset 40
	.cfi_offset 3, -40
	sub	rsp, 56
	.seh_stackalloc	56
	.cfi_def_cfa_offset 96
	.seh_endprologue
	.loc 1 189 5 is_stmt 1 view .LVU197
	.loc 1 190 5 is_stmt 0 view .LVU198
	mov	rdi, QWORD PTR __imp__errno[rip]
	.loc 1 189 11 view .LVU199
	mov	QWORD PTR 40[rsp], 0
	.loc 1 190 5 is_stmt 1 view .LVU200
	.loc 1 188 52 is_stmt 0 view .LVU201
	mov	rbx, rcx
	mov	rsi, rdx
	.loc 1 190 5 view .LVU202
	call	rdi
.LVL55:
	.loc 1 191 14 view .LVU203
	lea	rdx, 40[rsp]
	mov	r8d, 10
	mov	rcx, rbx
	.loc 1 190 11 discriminator 1 view .LVU204
	mov	DWORD PTR [rax], 0
	.loc 1 191 5 is_stmt 1 view .LVU205
	.loc 1 191 14 is_stmt 0 view .LVU206
	call	"strtol"
.LVL56:
	mov	ebp, eax
.LVL57:
	.loc 1 193 5 is_stmt 1 view .LVU207
	.loc 1 193 9 is_stmt 0 view .LVU208
	call	rdi
.LVL58:
	.loc 1 193 9 discriminator 1 view .LVU209
	mov	eax, DWORD PTR [rax]
	.loc 1 193 35 discriminator 1 view .LVU210
	test	eax, eax
	jne	.L32
	.loc 1 193 27 discriminator 2 view .LVU211
	mov	rdx, QWORD PTR 40[rsp]
	.loc 1 193 20 discriminator 2 view .LVU212
	cmp	rdx, rbx
	je	.L32
	.loc 1 193 35 discriminator 3 view .LVU213
	cmp	BYTE PTR [rdx], 0
	jne	.L32
	.loc 1 195 5 is_stmt 1 view .LVU214
	.loc 1 195 12 is_stmt 0 view .LVU215
	mov	DWORD PTR [rsi], ebp
	.loc 1 196 5 is_stmt 1 view .LVU216
.L29:
	.loc 1 197 1 is_stmt 0 view .LVU217
	add	rsp, 56
	.cfi_remember_state
	.cfi_def_cfa_offset 40
	pop	rbx
	.cfi_restore 3
	.cfi_def_cfa_offset 32
.LVL59:
	.loc 1 197 1 view .LVU218
	pop	rsi
	.cfi_restore 4
	.cfi_def_cfa_offset 24
.LVL60:
	.loc 1 197 1 view .LVU219
	pop	rdi
	.cfi_restore 5
	.cfi_def_cfa_offset 16
	pop	rbp
	.cfi_restore 6
	.cfi_def_cfa_offset 8
.LVL61:
	.loc 1 197 1 view .LVU220
	ret
.LVL62:
	.p2align 4,,10
	.p2align 3
.L32:
	.cfi_restore_state
	.loc 1 194 16 view .LVU221
	mov	eax, -1
	jmp	.L29
	.cfi_endproc
.LFE33:
	.seh_endproc
	.p2align 4
	.def	"temperature_hist";	.scl	3;	.type	32;	.endef
	.seh_proc	"temperature_hist"
"temperature_hist":
.LVL63:
.LFB30:
	.loc 1 137 64 is_stmt 1 view -0
	.cfi_startproc
	.loc 1 137 64 is_stmt 0 view .LVU223
	push	rdi
	.seh_pushreg	rdi
	.cfi_def_cfa_offset 16
	.cfi_offset 5, -16
	push	rsi
	.seh_pushreg	rsi
	.cfi_def_cfa_offset 24
	.cfi_offset 4, -24
	push	rbx
	.seh_pushreg	rbx
	.cfi_def_cfa_offset 32
	.cfi_offset 3, -32
	sub	rsp, 16
	.seh_stackalloc	16
	.cfi_def_cfa_offset 48
	movaps	XMMWORD PTR [rsp], xmm6
	.seh_savexmm	xmm6, 0
	.cfi_offset 23, -48
	.seh_endprologue
	.loc 1 138 5 is_stmt 1 view .LVU224
	pxor	xmm0, xmm0
.LBB32:
	.loc 1 140 27 is_stmt 0 discriminator 2 view .LVU225
	lea	r10d, -1[rdx]
.LBE32:
	.loc 1 138 5 view .LVU226
	movups	XMMWORD PTR [r8], xmm0
	movups	XMMWORD PTR 16[r8], xmm0
	movups	XMMWORD PTR 32[r8], xmm0
	movups	XMMWORD PTR 48[r8], xmm0
	movups	XMMWORD PTR 64[r8], xmm0
	.loc 1 140 5 is_stmt 1 view .LVU227
.LBB40:
	.loc 1 140 10 view .LVU228
.LVL64:
	.loc 1 140 23 discriminator 2 view .LVU229
	cmp	r10d, 1
	jle	.L33
.LBB33:
.LBB34:
	.loc 1 142 37 is_stmt 0 view .LVU230
	mov	edx, edx
	.loc 1 142 37 view .LVU231
	movss	xmm1, DWORD PTR .LC9[rip]
	.loc 1 146 21 view .LVU232
	movss	xmm2, DWORD PTR .LC10[rip]
	mov	esi, r10d
	lea	r9, 0[0+rdx*4]
	.loc 1 147 21 view .LVU233
	movss	xmm3, DWORD PTR .LC11[rip]
	.loc 1 148 21 view .LVU234
	movss	xmm4, DWORD PTR .LC12[rip]
	.loc 1 142 37 view .LVU235
	mov	r11d, 1
	.loc 1 149 21 view .LVU236
	movss	xmm5, DWORD PTR .LC13[rip]
	lea	rbx, 4[rcx+r9]
.LVL65:
	.p2align 4
	.p2align 3
.L35:
	.loc 1 149 21 view .LVU237
.LBE34:
	.loc 1 141 27 is_stmt 1 discriminator 2 view .LVU238
.LBE33:
.LBE40:
	.loc 1 137 64 is_stmt 0 view .LVU239
	mov	rcx, rbx
.LBB41:
.LBB38:
	.loc 1 141 18 view .LVU240
	mov	edx, 1
.LVL66:
	.p2align 4
	.p2align 3
.L73:
.LBB35:
	.loc 1 142 13 is_stmt 1 view .LVU241
	.loc 1 142 19 is_stmt 0 view .LVU242
	movss	xmm0, DWORD PTR [rcx]
.LVL67:
	.loc 1 143 13 is_stmt 1 view .LVU243
	.loc 1 145 13 view .LVU244
	.loc 1 145 16 is_stmt 0 view .LVU245
	mov	rax, r8
	comiss	xmm1, xmm0
	ja	.L36
.LVL68:
	.loc 1 146 18 is_stmt 1 view .LVU246
	.loc 1 146 21 is_stmt 0 view .LVU247
	comiss	xmm2, xmm0
	.loc 1 166 17 view .LVU248
	lea	rax, 4[r8]
.LVL69:
	.loc 1 146 21 view .LVU249
	ja	.L36
	.loc 1 147 18 is_stmt 1 view .LVU250
	.loc 1 147 21 is_stmt 0 view .LVU251
	comiss	xmm3, xmm0
	.loc 1 166 17 view .LVU252
	lea	rax, 8[r8]
	.loc 1 147 21 view .LVU253
	ja	.L36
	.loc 1 148 18 is_stmt 1 view .LVU254
	.loc 1 148 21 is_stmt 0 view .LVU255
	comiss	xmm4, xmm0
	.loc 1 166 17 view .LVU256
	lea	rax, 12[r8]
	.loc 1 148 21 view .LVU257
	ja	.L36
	.loc 1 149 18 is_stmt 1 view .LVU258
	.loc 1 149 21 is_stmt 0 view .LVU259
	comiss	xmm5, xmm0
	.loc 1 166 17 view .LVU260
	lea	rax, 16[r8]
	.loc 1 149 21 view .LVU261
	ja	.L36
	.loc 1 150 18 is_stmt 1 view .LVU262
	.loc 1 150 21 is_stmt 0 view .LVU263
	movss	xmm6, DWORD PTR .LC14[rip]
	.loc 1 166 17 view .LVU264
	lea	rax, 20[r8]
	.loc 1 150 21 view .LVU265
	comiss	xmm6, xmm0
	ja	.L36
	.loc 1 151 18 is_stmt 1 view .LVU266
	.loc 1 151 21 is_stmt 0 view .LVU267
	movss	xmm6, DWORD PTR .LC15[rip]
	.loc 1 166 17 view .LVU268
	lea	rax, 24[r8]
	.loc 1 151 21 view .LVU269
	comiss	xmm6, xmm0
	ja	.L36
	.loc 1 152 18 is_stmt 1 view .LVU270
	.loc 1 152 21 is_stmt 0 view .LVU271
	movss	xmm6, DWORD PTR .LC16[rip]
	.loc 1 166 17 view .LVU272
	lea	rax, 28[r8]
	.loc 1 152 21 view .LVU273
	comiss	xmm6, xmm0
	jbe	.L94
	.p2align 4
	.p2align 3
.L36:
	.loc 1 166 13 is_stmt 1 view .LVU274
.LBE35:
	.loc 1 141 37 is_stmt 0 discriminator 1 view .LVU275
	add	edx, 1
.LVL70:
.LBB36:
	.loc 1 166 20 view .LVU276
	add	DWORD PTR [rax], 1
.LBE36:
	.loc 1 141 37 is_stmt 1 discriminator 1 view .LVU277
.LVL71:
	.loc 1 141 27 discriminator 2 view .LVU278
	add	rcx, r9
	cmp	edx, r10d
	jne	.L73
.LBE38:
	.loc 1 140 33 discriminator 1 view .LVU279
.LVL72:
	.loc 1 140 23 discriminator 2 view .LVU280
	add	r11, 1
.LVL73:
	.loc 1 140 23 is_stmt 0 discriminator 2 view .LVU281
	add	rbx, 4
	cmp	rsi, r11
	jne	.L35
.LVL74:
.L33:
	.loc 1 140 23 discriminator 2 view .LVU282
.LBE41:
	.loc 1 169 1 view .LVU283
	movaps	xmm6, XMMWORD PTR [rsp]
	add	rsp, 16
	.cfi_remember_state
	.cfi_restore 23
	.cfi_def_cfa_offset 32
	pop	rbx
	.cfi_restore 3
	.cfi_def_cfa_offset 24
	pop	rsi
	.cfi_restore 4
	.cfi_def_cfa_offset 16
	pop	rdi
	.cfi_restore 5
	.cfi_def_cfa_offset 8
	ret
.LVL75:
.L94:
	.cfi_restore_state
.LBB42:
.LBB39:
.LBB37:
	.loc 1 153 18 is_stmt 1 view .LVU284
	.loc 1 153 21 is_stmt 0 view .LVU285
	movss	xmm6, DWORD PTR .LC17[rip]
	.loc 1 166 17 view .LVU286
	lea	rax, 32[r8]
	.loc 1 153 21 view .LVU287
	comiss	xmm6, xmm0
	ja	.L36
	.loc 1 154 18 is_stmt 1 view .LVU288
	.loc 1 154 21 is_stmt 0 view .LVU289
	movss	xmm6, DWORD PTR .LC18[rip]
	.loc 1 166 17 view .LVU290
	lea	rax, 36[r8]
	.loc 1 154 21 view .LVU291
	comiss	xmm6, xmm0
	ja	.L36
	.loc 1 155 18 is_stmt 1 view .LVU292
	.loc 1 155 21 is_stmt 0 view .LVU293
	movss	xmm6, DWORD PTR .LC19[rip]
	.loc 1 166 17 view .LVU294
	lea	rax, 40[r8]
	.loc 1 155 21 view .LVU295
	comiss	xmm6, xmm0
	ja	.L36
	.loc 1 156 18 is_stmt 1 view .LVU296
	.loc 1 156 21 is_stmt 0 view .LVU297
	movss	xmm6, DWORD PTR .LC20[rip]
	.loc 1 166 17 view .LVU298
	lea	rax, 44[r8]
	.loc 1 156 21 view .LVU299
	comiss	xmm6, xmm0
	ja	.L36
	.loc 1 157 18 is_stmt 1 view .LVU300
	.loc 1 157 21 is_stmt 0 view .LVU301
	movss	xmm6, DWORD PTR .LC21[rip]
	.loc 1 166 17 view .LVU302
	lea	rax, 48[r8]
	.loc 1 157 21 view .LVU303
	comiss	xmm6, xmm0
	ja	.L36
	.loc 1 158 18 is_stmt 1 view .LVU304
	.loc 1 158 21 is_stmt 0 view .LVU305
	movss	xmm6, DWORD PTR .LC22[rip]
	.loc 1 166 17 view .LVU306
	lea	rax, 52[r8]
	.loc 1 158 21 view .LVU307
	comiss	xmm6, xmm0
	ja	.L36
	.loc 1 159 18 is_stmt 1 view .LVU308
	.loc 1 159 21 is_stmt 0 view .LVU309
	movss	xmm6, DWORD PTR .LC23[rip]
	.loc 1 166 17 view .LVU310
	lea	rax, 56[r8]
	.loc 1 159 21 view .LVU311
	comiss	xmm6, xmm0
	ja	.L36
	.loc 1 160 18 is_stmt 1 view .LVU312
	.loc 1 160 21 is_stmt 0 view .LVU313
	movss	xmm6, DWORD PTR .LC24[rip]
	.loc 1 166 17 view .LVU314
	lea	rax, 60[r8]
	.loc 1 160 21 view .LVU315
	comiss	xmm6, xmm0
	ja	.L36
	.loc 1 161 18 is_stmt 1 view .LVU316
	.loc 1 161 21 is_stmt 0 view .LVU317
	movss	xmm6, DWORD PTR .LC25[rip]
	.loc 1 166 17 view .LVU318
	lea	rax, 64[r8]
	.loc 1 161 21 view .LVU319
	comiss	xmm6, xmm0
	ja	.L36
	.loc 1 162 18 is_stmt 1 view .LVU320
	.loc 1 162 21 is_stmt 0 view .LVU321
	movss	xmm6, DWORD PTR .LC26[rip]
	.loc 1 166 17 view .LVU322
	lea	rax, 68[r8]
	.loc 1 162 21 view .LVU323
	comiss	xmm6, xmm0
	ja	.L36
	.loc 1 163 18 is_stmt 1 view .LVU324
	.loc 1 166 17 is_stmt 0 view .LVU325
	movss	xmm6, DWORD PTR .LC27[rip]
	lea	rdi, 76[r8]
	lea	rax, 72[r8]
	comiss	xmm6, xmm0
	cmovbe	rax, rdi
	jmp	.L36
.LBE37:
.LBE39:
.LBE42:
	.cfi_endproc
.LFE30:
	.seh_endproc
	.section .rdata,"dr"
.LC32:
	.ascii "--n\0"
.LC33:
	.ascii "--steps\0"
.LC34:
	.ascii "--out\0"
.LC35:
	.ascii "-h\0"
.LC36:
	.ascii "--help\0"
	.align 8
.LC37:
	.ascii "\320\275\320\265 \321\205\320\262\320\260\321\202\320\270\320\273\320\276 \320\277\320\260\320\274\321\217\321\202\320\270 \320\275\320\260 \321\201\320\265\321\202\320\272\321\203 %d x %d\12\0"
.LC41:
	.ascii "w\0"
	.align 8
.LC42:
	.ascii "\320\275\320\265 \321\203\320\264\320\260\320\273\320\276\321\201\321\214 \320\276\321\202\320\272\321\200\321\213\321\202\321\214 %s: %s\12\0"
.LC43:
	.ascii "n=%d steps=%d seed=%u\12\0"
	.align 8
.LC44:
	.ascii "# step total_heat max_temp hist0..hist19\12\0"
.LC45:
	.ascii "%d %.6f %.6f\0"
.LC46:
	.ascii " %d\0"
	.section	.text.startup,"x"
	.p2align 4
	.globl	"main"
	.def	"main";	.scl	2;	.type	32;	.endef
	.seh_proc	"main"
"main":
.LVL76:
.LFB35:
	.loc 1 226 33 is_stmt 1 view -0
	.cfi_startproc
	.loc 1 226 33 is_stmt 0 view .LVU327
	push	r15
	.seh_pushreg	r15
	.cfi_def_cfa_offset 16
	.cfi_offset 15, -16
	push	r14
	.seh_pushreg	r14
	.cfi_def_cfa_offset 24
	.cfi_offset 14, -24
	push	r13
	.seh_pushreg	r13
	.cfi_def_cfa_offset 32
	.cfi_offset 13, -32
	push	r12
	.seh_pushreg	r12
	.cfi_def_cfa_offset 40
	.cfi_offset 12, -40
	push	rbp
	.seh_pushreg	rbp
	.cfi_def_cfa_offset 48
	.cfi_offset 6, -48
	push	rdi
	.seh_pushreg	rdi
	.cfi_def_cfa_offset 56
	.cfi_offset 5, -56
	push	rsi
	.seh_pushreg	rsi
	.cfi_def_cfa_offset 64
	.cfi_offset 4, -64
	push	rbx
	.seh_pushreg	rbx
	.cfi_def_cfa_offset 72
	.cfi_offset 3, -72
	sub	rsp, 248
	.seh_stackalloc	248
	.cfi_def_cfa_offset 320
	movaps	XMMWORD PTR 192[rsp], xmm6
	.seh_savexmm	xmm6, 192
	movaps	XMMWORD PTR 208[rsp], xmm7
	.seh_savexmm	xmm7, 208
	movaps	XMMWORD PTR 224[rsp], xmm8
	.seh_savexmm	xmm8, 224
	.cfi_offset 23, -128
	.cfi_offset 24, -112
	.cfi_offset 25, -96
	.seh_endprologue
	.loc 1 226 33 view .LVU328
	mov	r13d, ecx
	mov	r12, rdx
	call	"__main"
.LVL77:
	.loc 1 227 5 is_stmt 1 view .LVU329
	.loc 1 227 9 is_stmt 0 view .LVU330
	mov	DWORD PTR 88[rsp], 512
	.loc 1 228 5 is_stmt 1 view .LVU331
	.loc 1 228 9 is_stmt 0 view .LVU332
	mov	DWORD PTR 92[rsp], 100
	.loc 1 229 5 is_stmt 1 view .LVU333
.LVL78:
	.loc 1 231 5 view .LVU334
.LBB61:
.LBI61:
	.loc 1 200 12 view .LVU335
.LBB62:
	.loc 1 202 5 view .LVU336
.LBB63:
	.loc 1 202 10 view .LVU337
	.loc 1 202 23 discriminator 2 view .LVU338
	cmp	r13d, 1
	jle	.L96
	lea	r14d, -2[r13]
	lea	rsi, 8[r12]
	mov	ebx, 2
.LBE63:
.LBE62:
.LBE61:
	.loc 1 229 17 is_stmt 0 view .LVU339
	xor	edi, edi
	and	r14d, -2
	add	r14d, 4
	jmp	.L105
.LVL79:
	.p2align 4,,10
	.p2align 3
.L144:
.LBB72:
.LBB67:
.LBB64:
	.loc 1 204 13 is_stmt 1 view .LVU340
	.loc 1 204 16 is_stmt 0 view .LVU341
	cmp	r13d, ebx
	je	.L98
	.loc 1 204 46 discriminator 1 view .LVU342
	mov	eax, ebx
	.loc 1 204 32 discriminator 1 view .LVU343
	lea	rdx, 88[rsp]
.LVL80:
	.loc 1 204 32 discriminator 1 view .LVU344
	mov	rcx, QWORD PTR [r12+rax*8]
	call	"parse_int"
.LVL81:
	.loc 1 204 29 discriminator 2 view .LVU345
	test	eax, eax
	jne	.L98
.L102:
	.loc 1 202 32 is_stmt 1 discriminator 1 view .LVU346
.LVL82:
	.loc 1 202 23 discriminator 2 view .LVU347
	add	ebx, 2
.LVL83:
	.loc 1 202 23 is_stmt 0 discriminator 2 view .LVU348
	add	rsi, 16
	cmp	ebx, r14d
	je	.L143
.LVL84:
.L105:
	.loc 1 203 9 is_stmt 1 view .LVU349
	.loc 1 203 14 is_stmt 0 view .LVU350
	mov	rbp, QWORD PTR [rsi]
	lea	rdx, .LC32[rip]
	mov	rcx, rbp
	call	"strcmp"
.LVL85:
	.loc 1 203 12 discriminator 1 view .LVU351
	test	eax, eax
	je	.L144
	.loc 1 206 16 is_stmt 1 view .LVU352
	.loc 1 206 21 is_stmt 0 view .LVU353
	lea	rdx, .LC33[rip]
	mov	rcx, rbp
	call	"strcmp"
.LVL86:
	.loc 1 206 19 discriminator 1 view .LVU354
	test	eax, eax
	jne	.L100
	.loc 1 207 13 is_stmt 1 view .LVU355
.LVL87:
	.loc 1 207 16 is_stmt 0 view .LVU356
	cmp	r13d, ebx
	je	.L98
	.loc 1 207 46 discriminator 1 view .LVU357
	mov	eax, ebx
	.loc 1 207 32 discriminator 1 view .LVU358
	lea	rdx, 92[rsp]
.LVL88:
	.loc 1 207 32 discriminator 1 view .LVU359
	mov	rcx, QWORD PTR [r12+rax*8]
	call	"parse_int"
.LVL89:
	.loc 1 207 29 discriminator 2 view .LVU360
	test	eax, eax
	je	.L102
.LVL90:
	.p2align 4
	.p2align 3
.L98:
	.loc 1 207 29 discriminator 2 view .LVU361
.LBE64:
.LBE67:
.LBE72:
	.loc 1 234 5 is_stmt 1 view .LVU362
	.loc 1 235 9 view .LVU363
	mov	rbx, QWORD PTR [r12]
	mov	ecx, 2
	call	[QWORD PTR __imp___acrt_iob_func[rip]]
.LVL91:
	.loc 1 235 9 is_stmt 0 discriminator 1 view .LVU364
	mov	rcx, rax
	mov	rdx, rbx
	call	"usage"
.LVL92:
	.loc 1 236 9 is_stmt 1 view .LVU365
	.loc 1 236 16 is_stmt 0 view .LVU366
	mov	eax, 2
.LVL93:
.L95:
	.loc 1 293 1 view .LVU367
	movaps	xmm6, XMMWORD PTR 192[rsp]
	movaps	xmm7, XMMWORD PTR 208[rsp]
	movaps	xmm8, XMMWORD PTR 224[rsp]
	add	rsp, 248
	.cfi_remember_state
	.cfi_restore 25
	.cfi_restore 24
	.cfi_restore 23
	.cfi_def_cfa_offset 72
	pop	rbx
	.cfi_restore 3
	.cfi_def_cfa_offset 64
	pop	rsi
	.cfi_restore 4
	.cfi_def_cfa_offset 56
	pop	rdi
	.cfi_restore 5
	.cfi_def_cfa_offset 48
	pop	rbp
	.cfi_restore 6
	.cfi_def_cfa_offset 40
	pop	r12
	.cfi_restore 12
	.cfi_def_cfa_offset 32
	pop	r13
	.cfi_restore 13
	.cfi_def_cfa_offset 24
	pop	r14
	.cfi_restore 14
	.cfi_def_cfa_offset 16
	pop	r15
	.cfi_restore 15
	.cfi_def_cfa_offset 8
	ret
.LVL94:
	.p2align 4,,10
	.p2align 3
.L100:
	.cfi_restore_state
.LBB73:
.LBB68:
.LBB65:
	.loc 1 209 16 is_stmt 1 view .LVU368
	.loc 1 209 21 is_stmt 0 view .LVU369
	lea	rdx, .LC34[rip]
	mov	rcx, rbp
	call	"strcmp"
.LVL95:
	.loc 1 209 19 discriminator 1 view .LVU370
	test	eax, eax
	jne	.L101
	.loc 1 210 13 is_stmt 1 view .LVU371
.LVL96:
	.loc 1 210 16 is_stmt 0 view .LVU372
	cmp	r13d, ebx
	je	.L98
	.loc 1 212 13 is_stmt 1 view .LVU373
	.loc 1 212 29 is_stmt 0 view .LVU374
	mov	eax, ebx
	.loc 1 202 23 discriminator 2 view .LVU375
	add	ebx, 2
.LVL97:
	.loc 1 202 23 discriminator 2 view .LVU376
	add	rsi, 16
	.loc 1 212 29 view .LVU377
	mov	rdi, QWORD PTR [r12+rax*8]
.LVL98:
	.loc 1 202 32 is_stmt 1 discriminator 1 view .LVU378
	.loc 1 202 23 discriminator 2 view .LVU379
	cmp	ebx, r14d
	jne	.L105
.L143:
	.loc 1 202 23 is_stmt 0 discriminator 2 view .LVU380
.LBE65:
	.loc 1 221 5 is_stmt 1 view .LVU381
	.loc 1 221 9 is_stmt 0 view .LVU382
	mov	r13d, DWORD PTR 88[rsp]
.LVL99:
	.loc 1 221 20 view .LVU383
	lea	eax, -8[r13]
	.loc 1 221 8 view .LVU384
	cmp	eax, 4088
	ja	.L98
	.loc 1 221 37 discriminator 1 view .LVU385
	mov	r14d, DWORD PTR 92[rsp]
	.loc 1 221 56 discriminator 2 view .LVU386
	lea	eax, -10[r14]
	mov	DWORD PTR 72[rsp], r14d
	cmp	eax, 99990
	ja	.L98
.L106:
.LVL100:
	.loc 1 221 56 discriminator 2 view .LVU387
.LBE68:
.LBE73:
	.loc 1 232 5 is_stmt 1 view .LVU388
	.loc 1 239 5 view .LVU389
	.loc 1 239 20 is_stmt 0 view .LVU390
	mov	ebx, r13d
	.loc 1 240 18 view .LVU391
	mov	edx, 4
	.loc 1 239 12 view .LVU392
	mov	rsi, rbx
	imul	rsi, rbx
.LVL101:
	.loc 1 240 5 is_stmt 1 view .LVU393
	.loc 1 240 18 is_stmt 0 view .LVU394
	mov	rcx, rsi
	call	"calloc"
.LVL102:
	.loc 1 241 19 view .LVU395
	mov	edx, 4
	mov	rcx, rsi
	.loc 1 242 33 view .LVU396
	sal	rsi, 2
.LVL103:
	.loc 1 240 18 view .LVU397
	mov	r12, rax
.LVL104:
	.loc 1 241 5 is_stmt 1 view .LVU398
	.loc 1 241 19 is_stmt 0 view .LVU399
	call	"calloc"
.LVL105:
	.loc 1 242 20 view .LVU400
	mov	rcx, rsi
	.loc 1 241 19 view .LVU401
	mov	rbp, rax
.LVL106:
	.loc 1 242 5 is_stmt 1 view .LVU402
	.loc 1 242 20 is_stmt 0 view .LVU403
	call	"malloc"
.LVL107:
	.loc 1 243 9 view .LVU404
	test	r12, r12
	.loc 1 242 20 view .LVU405
	mov	r15, rax
.LVL108:
	.loc 1 243 5 is_stmt 1 view .LVU406
	.loc 1 243 9 is_stmt 0 view .LVU407
	sete	al
.LVL109:
	.loc 1 243 17 view .LVU408
	test	rbp, rbp
	sete	dl
	.loc 1 243 23 discriminator 1 view .LVU409
	or	al, dl
	jne	.L126
	test	r15, r15
	je	.L126
.LBB74:
.LBB75:
.LBB76:
	.loc 1 67 58 discriminator 3 view .LVU410
	movss	xmm1, DWORD PTR .LC29[rip]
	mov	rcx, r15
	lea	r8, [r15+rsi]
.LBE76:
	.loc 1 65 14 view .LVU411
	mov	eax, 12345
	.loc 1 65 14 view .LVU412
	.p2align 6
	.p2align 4
	.p2align 3
.L112:
.LVL110:
.LBB81:
	.loc 1 67 9 is_stmt 1 view .LVU413
.LBB77:
.LBI77:
	.loc 1 55 17 view .LVU414
.LBB78:
	.loc 1 56 5 view .LVU415
	.loc 1 57 5 view .LVU416
	.loc 1 57 12 is_stmt 0 view .LVU417
	mov	edx, eax
.LBE78:
.LBE77:
	.loc 1 67 58 discriminator 3 view .LVU418
	movaps	xmm0, xmm1
.LBB80:
.LBB79:
	.loc 1 57 12 view .LVU419
	sal	edx, 13
	.loc 1 57 7 view .LVU420
	xor	eax, edx
.LVL111:
	.loc 1 58 5 is_stmt 1 view .LVU421
	.loc 1 58 12 is_stmt 0 view .LVU422
	mov	edx, eax
	shr	edx, 17
	.loc 1 58 7 view .LVU423
	xor	edx, eax
.LVL112:
	.loc 1 59 5 is_stmt 1 view .LVU424
	.loc 1 59 12 is_stmt 0 view .LVU425
	mov	eax, edx
	sal	eax, 5
	.loc 1 59 7 view .LVU426
	xor	eax, edx
	.loc 1 60 5 is_stmt 1 view .LVU427
.LVL113:
	.loc 1 61 5 view .LVU428
	.loc 1 61 5 is_stmt 0 view .LVU429
.LBE79:
.LBE80:
	.loc 1 67 58 discriminator 1 view .LVU430
	and	edx, 1
	je	.L111
	.loc 1 67 58 discriminator 2 view .LVU431
	movss	xmm0, DWORD PTR .LC30[rip]
.L111:
	.loc 1 67 18 discriminator 4 view .LVU432
	movss	DWORD PTR [rcx], xmm0
	.loc 1 66 36 is_stmt 1 discriminator 1 view .LVU433
	.loc 1 66 26 discriminator 2 view .LVU434
	add	rcx, 4
	cmp	rcx, r8
	jne	.L112
.LVL114:
	.loc 1 66 26 is_stmt 0 discriminator 2 view .LVU435
.LBE81:
.LBE75:
.LBE74:
.LBB84:
.LBB85:
	.loc 1 71 23 is_stmt 1 discriminator 2 view .LVU436
	.loc 1 71 27 is_stmt 0 discriminator 2 view .LVU437
	lea	edx, -1[r13]
.LBB86:
	.loc 1 74 47 view .LVU438
	pxor	xmm6, xmm6
	lea	esi, -2[r13]
	mov	QWORD PTR 56[rsp], r12
	cvtsi2ss	xmm6, edx
	mov	r11d, esi
	movd	xmm7, edx
	mov	QWORD PTR 64[rsp], rdi
	shr	r11d, 2
	pshufd	xmm4, xmm7, 0
	lea	r10, 0[0+rbx*4]
	movss	xmm5, DWORD PTR .LC38[rip]
	mov	ebx, r11d
.LVL115:
	.loc 1 74 47 view .LVU439
	sal	r11d, 2
	lea	rcx, [r10+r12]
	movdqa	xmm8, XMMWORD PTR .LC31[rip]
	.loc 1 72 27 discriminator 66562 view .LVU440
	movdqa	xmm2, XMMWORD PTR .LC40[rip]
	lea	r8, 4[r12+r10]
.LVL116:
	.loc 1 72 27 is_stmt 1 discriminator 2 view .LVU441
	.loc 1 74 47 is_stmt 0 view .LVU442
	mov	r9d, 1
	movss	xmm7, DWORD PTR .LC38[rip]
	movaps	xmm3, xmm6
	sal	rbx, 4
	lea	edi, 1[r11]
	shufps	xmm5, xmm5, 0
	shufps	xmm3, xmm3, 0
.LVL117:
	.p2align 4
	.p2align 3
.L113:
	.loc 1 74 47 view .LVU443
	lea	r12, [rbx+r8]
.LBE86:
.LBE85:
.LBE84:
.LBB89:
.LBB83:
.LBB82:
	.loc 1 67 58 discriminator 2 view .LVU444
	mov	rax, r8
	movdqa	xmm1, xmm8
	.p2align 6
	.p2align 4
	.p2align 3
.L116:
.LBE82:
.LBE83:
.LBE89:
.LBB90:
.LBB88:
.LBB87:
	.loc 1 73 13 is_stmt 1 view .LVU445
	.loc 1 74 40 is_stmt 0 discriminator 66560 view .LVU446
	movdqa	xmm0, xmm4
	add	rax, 16
	psubd	xmm0, xmm1
	.loc 1 72 27 discriminator 66562 view .LVU447
	paddd	xmm1, xmm2
	.loc 1 74 26 discriminator 66560 view .LVU448
	cvtdq2ps	xmm0, xmm0
	.loc 1 74 24 discriminator 66560 view .LVU449
	mulps	xmm0, xmm5
	.loc 1 74 45 discriminator 66560 view .LVU450
	divps	xmm0, xmm3
	.loc 1 73 50 discriminator 66560 view .LVU451
	movups	XMMWORD PTR -16[rax], xmm0
	.loc 1 72 37 is_stmt 1 discriminator 1 view .LVU452
	.loc 1 72 27 discriminator 2 view .LVU453
	cmp	r12, rax
	jne	.L116
	cmp	esi, r11d
	je	.L114
	mov	eax, edi
.L115:
.LVL118:
	.loc 1 73 13 view .LVU454
	.loc 1 74 40 is_stmt 0 discriminator 32768 view .LVU455
	mov	r12d, edx
	.loc 1 74 26 discriminator 32768 view .LVU456
	pxor	xmm0, xmm0
	.loc 1 74 40 discriminator 32768 view .LVU457
	sub	r12d, eax
	.loc 1 74 26 discriminator 32768 view .LVU458
	cvtsi2ss	xmm0, r12d
	.loc 1 74 24 discriminator 32768 view .LVU459
	mulss	xmm0, xmm7
	.loc 1 74 45 discriminator 32768 view .LVU460
	divss	xmm0, xmm6
	.loc 1 73 50 discriminator 32768 view .LVU461
	movss	DWORD PTR [rcx+rax*4], xmm0
	.loc 1 72 37 is_stmt 1 discriminator 1 view .LVU462
.LVL119:
	.loc 1 72 27 discriminator 2 view .LVU463
	.loc 1 72 27 is_stmt 0 discriminator 32770 view .LVU464
	add	rax, 1
.LVL120:
	.loc 1 72 27 discriminator 32770 view .LVU465
	cmp	edx, eax
	jg	.L115
.LVL121:
.L114:
	.loc 1 72 27 discriminator 32770 view .LVU466
.LBE87:
	.loc 1 71 33 is_stmt 1 discriminator 1 view .LVU467
	add	r9d, 1
.LVL122:
	.loc 1 71 23 discriminator 2 view .LVU468
	add	rcx, r10
	add	r8, r10
	cmp	r9d, edx
	jl	.L113
.LBE88:
.LBE90:
	.loc 1 254 17 is_stmt 0 view .LVU469
	mov	rdi, QWORD PTR 64[rsp]
.LVL123:
	.loc 1 254 5 is_stmt 1 view .LVU470
	.loc 1 254 17 is_stmt 0 view .LVU471
	mov	r12, QWORD PTR 56[rsp]
	mov	ecx, 1
	mov	rsi, QWORD PTR __imp___acrt_iob_func[rip]
	call	rsi
.LVL124:
	mov	rbx, rax
.LVL125:
	.loc 1 255 5 is_stmt 1 view .LVU472
	.loc 1 255 8 is_stmt 0 view .LVU473
	test	rdi, rdi
	je	.L119
	.loc 1 256 9 is_stmt 1 view .LVU474
	.loc 1 256 15 is_stmt 0 view .LVU475
	lea	rdx, .LC41[rip]
	mov	rcx, rdi
	call	"fopen"
.LVL126:
	.loc 1 256 15 view .LVU476
	mov	rbx, rax
.LVL127:
	.loc 1 257 9 is_stmt 1 view .LVU477
	.loc 1 257 12 is_stmt 0 view .LVU478
	test	rax, rax
	je	.L145
.L119:
	.loc 1 267 5 is_stmt 1 view .LVU479
	mov	r9d, r14d
	mov	r8d, r13d
	lea	rdx, .LC43[rip]
	mov	rcx, rbx
	mov	DWORD PTR 32[rsp], 12345
.LBB91:
	.loc 1 271 14 is_stmt 0 view .LVU480
	mov	edi, 1
.LBE91:
	.loc 1 267 5 view .LVU481
	call	__mingw_fprintf
.LVL128:
	.loc 1 268 5 is_stmt 1 view .LVU482
	mov	r9, rbx
	mov	r8d, 41
	mov	edx, 1
	lea	rcx, .LC44[rip]
	call	"fwrite"
.LVL129:
	.loc 1 270 5 view .LVU483
	.loc 1 271 5 view .LVU484
.LBB99:
	.loc 1 271 10 view .LVU485
	.loc 1 271 23 discriminator 2 view .LVU486
	mov	eax, DWORD PTR 72[rsp]
	mov	QWORD PTR 72[rsp], rsi
	add	eax, 1
	mov	DWORD PTR 56[rsp], eax
	jmp	.L122
.LVL130:
	.p2align 4,,10
	.p2align 3
.L120:
	.loc 1 271 34 discriminator 1 view .LVU487
	add	edi, 1
.LVL131:
	.loc 1 271 23 discriminator 2 view .LVU488
	cmp	edi, DWORD PTR 56[rsp]
	je	.L146
.L125:
	.loc 1 271 23 is_stmt 0 discriminator 2 view .LVU489
	mov	rax, r12
	mov	r12, rbp
.LVL132:
	.loc 1 271 23 discriminator 2 view .LVU490
	mov	rbp, rax
.LVL133:
.L122:
.LBB92:
	.loc 1 272 9 is_stmt 1 view .LVU491
	mov	r9d, r13d
	mov	r8, r15
	mov	rdx, rbp
	mov	rcx, r12
	call	"step"
.LVL134:
	.loc 1 274 9 view .LVU492
	.loc 1 275 9 view .LVU493
	.loc 1 276 9 view .LVU494
	.loc 1 278 9 view .LVU495
	.loc 1 272 9 is_stmt 0 view .LVU496
	imul	eax, edi, -858993459
	ror	eax
	.loc 1 278 12 view .LVU497
	cmp	eax, 429496729
	ja	.L120
	.loc 1 279 13 is_stmt 1 view .LVU498
	.loc 1 279 24 is_stmt 0 view .LVU499
	mov	edx, r13d
	mov	rcx, rbp
	lea	r14, 108[rsp]
	call	"total_heat"
.LVL135:
	.loc 1 280 23 view .LVU500
	mov	edx, r13d
	mov	rcx, rbp
	lea	rsi, 188[rsp]
	.loc 1 279 24 view .LVU501
	movsd	QWORD PTR 64[rsp], xmm0
	.loc 1 280 13 is_stmt 1 view .LVU502
	.loc 1 280 23 is_stmt 0 view .LVU503
	call	"max_temp"
.LVL136:
	.loc 1 281 13 view .LVU504
	lea	r8, 108[rsp]
	mov	edx, r13d
	mov	rcx, rbp
	.loc 1 280 23 view .LVU505
	movaps	xmm6, xmm0
	.loc 1 280 21 discriminator 1 view .LVU506
	movss	DWORD PTR 104[rsp], xmm0
	.loc 1 281 13 is_stmt 1 view .LVU507
	call	"temperature_hist"
.LVL137:
	.loc 1 282 13 view .LVU508
.LBB93:
.LBI93:
	.loc 1 171 13 view .LVU509
.LBB94:
	.loc 1 172 5 view .LVU510
	mov	r9, QWORD PTR 64[rsp]
	mov	r8d, edi
	mov	rcx, rbx
	lea	rdx, .LC45[rip]
	cvtss2sd	xmm6, xmm6
	movsd	QWORD PTR 32[rsp], xmm6
	movq	xmm3, r9
	call	__mingw_fprintf
.LVL138:
	.loc 1 173 5 view .LVU511
.LBB95:
	.loc 1 173 10 view .LVU512
	.loc 1 173 23 discriminator 2 view .LVU513
	.p2align 4
	.p2align 3
.L121:
	.loc 1 174 9 view .LVU514
	mov	r8d, DWORD PTR [r14]
	lea	rdx, .LC46[rip]
	mov	rcx, rbx
	.loc 1 173 23 is_stmt 0 discriminator 2 view .LVU515
	add	r14, 4
.LVL139:
	.loc 1 174 9 view .LVU516
	call	__mingw_fprintf
.LVL140:
	.loc 1 173 37 is_stmt 1 discriminator 1 view .LVU517
	.loc 1 173 23 discriminator 2 view .LVU518
	cmp	rsi, r14
	jne	.L121
.LBE95:
	.loc 1 175 5 view .LVU519
	mov	rdx, rbx
	mov	ecx, 10
.LBE94:
.LBE93:
.LBE92:
	.loc 1 271 34 is_stmt 0 discriminator 1 view .LVU520
	add	edi, 1
.LVL141:
.LBB98:
.LBB97:
.LBB96:
	.loc 1 175 5 view .LVU521
	call	"fputc"
.LVL142:
	.loc 1 175 5 view .LVU522
.LBE96:
.LBE97:
.LBE98:
	.loc 1 271 34 is_stmt 1 discriminator 1 view .LVU523
	.loc 1 271 23 discriminator 2 view .LVU524
	cmp	edi, DWORD PTR 56[rsp]
	jne	.L125
.L146:
	.loc 1 271 23 is_stmt 0 discriminator 2 view .LVU525
.LBE99:
	.loc 1 286 5 is_stmt 1 view .LVU526
	.loc 1 286 16 is_stmt 0 view .LVU527
	mov	ecx, 1
	call	[QWORD PTR 72[rsp]]
.LVL143:
	.loc 1 286 8 discriminator 1 view .LVU528
	cmp	rax, rbx
	je	.L123
	.loc 1 287 9 is_stmt 1 view .LVU529
	mov	rcx, rbx
	call	"fclose"
.LVL144:
.L123:
	.loc 1 289 5 view .LVU530
	mov	rcx, rbp
	call	"free"
.LVL145:
	.loc 1 290 5 view .LVU531
	mov	rcx, r12
	call	"free"
.LVL146:
	.loc 1 291 5 view .LVU532
	mov	rcx, r15
	call	"free"
.LVL147:
	.loc 1 292 5 view .LVU533
	.loc 1 233 16 is_stmt 0 view .LVU534
	xor	eax, eax
	jmp	.L95
.LVL148:
.L101:
.LBB100:
.LBB69:
.LBB66:
	.loc 1 213 16 is_stmt 1 view .LVU535
	.loc 1 213 21 is_stmt 0 view .LVU536
	lea	rdx, .LC35[rip]
	mov	rcx, rbp
	call	"strcmp"
.LVL149:
	.loc 1 213 19 discriminator 1 view .LVU537
	test	eax, eax
	je	.L103
	.loc 1 213 47 discriminator 2 view .LVU538
	lea	rdx, .LC36[rip]
	mov	rcx, rbp
	call	"strcmp"
.LVL150:
	.loc 1 213 43 discriminator 3 view .LVU539
	test	eax, eax
	jne	.L98
.L103:
	.loc 1 214 13 is_stmt 1 view .LVU540
	mov	rbx, QWORD PTR [r12]
.LVL151:
	.loc 1 214 13 is_stmt 0 view .LVU541
	mov	ecx, 1
	call	[QWORD PTR __imp___acrt_iob_func[rip]]
.LVL152:
	.loc 1 214 13 discriminator 1 view .LVU542
	mov	rcx, rax
	mov	rdx, rbx
	call	"usage"
.LVL153:
	.loc 1 215 13 is_stmt 1 view .LVU543
	.loc 1 215 13 is_stmt 0 view .LVU544
.LBE66:
.LBE69:
.LBE100:
	.loc 1 232 5 is_stmt 1 view .LVU545
	.loc 1 233 16 is_stmt 0 view .LVU546
	xor	eax, eax
	jmp	.L95
.LVL154:
.L145:
	.loc 1 258 13 is_stmt 1 view .LVU547
	.loc 1 259 30 is_stmt 0 view .LVU548
	call	[QWORD PTR __imp__errno[rip]]
.LVL155:
	.loc 1 258 13 discriminator 1 view .LVU549
	mov	ecx, DWORD PTR [rax]
	call	[QWORD PTR __imp_strerror[rip]]
.LVL156:
	.loc 1 258 13 discriminator 2 view .LVU550
	mov	ecx, 2
	.loc 1 258 13 discriminator 1 view .LVU551
	mov	rbx, rax
.LVL157:
	.loc 1 258 13 discriminator 2 view .LVU552
	call	rsi
.LVL158:
	.loc 1 258 13 discriminator 3 view .LVU553
	mov	r9, rbx
	mov	r8, rdi
	lea	rdx, .LC42[rip]
	mov	rcx, rax
	call	__mingw_fprintf
.LVL159:
.L142:
	.loc 1 260 13 is_stmt 1 view .LVU554
	mov	rcx, r12
	call	"free"
.LVL160:
	.loc 1 261 13 view .LVU555
	mov	rcx, rbp
	call	"free"
.LVL161:
	.loc 1 262 13 view .LVU556
	mov	rcx, r15
	call	"free"
.LVL162:
	.loc 1 263 13 view .LVU557
	.loc 1 248 16 is_stmt 0 view .LVU558
	mov	eax, 1
	jmp	.L95
.LVL163:
.L96:
.LBB101:
.LBB70:
	.loc 1 221 56 discriminator 2 view .LVU559
	mov	DWORD PTR 72[rsp], 100
	.loc 1 221 37 discriminator 1 view .LVU560
	mov	r14d, 100
.LBE70:
.LBE101:
	.loc 1 229 17 view .LVU561
	xor	edi, edi
.LBB102:
.LBB71:
	.loc 1 221 9 view .LVU562
	mov	r13d, 512
.LVL164:
	.loc 1 221 9 view .LVU563
	jmp	.L106
.LVL165:
.L126:
	.loc 1 221 9 view .LVU564
.LBE71:
.LBE102:
	.loc 1 244 9 is_stmt 1 view .LVU565
	mov	ecx, 2
	call	[QWORD PTR __imp___acrt_iob_func[rip]]
.LVL166:
	.loc 1 244 9 is_stmt 0 discriminator 1 view .LVU566
	mov	r9d, r13d
	mov	r8d, r13d
	lea	rdx, .LC37[rip]
	mov	rcx, rax
	call	__mingw_fprintf
.LVL167:
	.loc 1 245 9 is_stmt 1 view .LVU567
	jmp	.L142
	.cfi_endproc
.LFE35:
	.seh_endproc
	.section .rdata,"dr"
	.align 4
.LC0:
	.long	1056964608
	.align 4
.LC9:
	.long	1084227584
	.align 4
.LC10:
	.long	1092616192
	.align 4
.LC11:
	.long	1097859072
	.align 4
.LC12:
	.long	1101004800
	.align 4
.LC13:
	.long	1103626240
	.align 4
.LC14:
	.long	1106247680
	.align 4
.LC15:
	.long	1108082688
	.align 4
.LC16:
	.long	1109393408
	.align 4
.LC17:
	.long	1110704128
	.align 4
.LC18:
	.long	1112014848
	.align 4
.LC19:
	.long	1113325568
	.align 4
.LC20:
	.long	1114636288
	.align 4
.LC21:
	.long	1115815936
	.align 4
.LC22:
	.long	1116471296
	.align 4
.LC23:
	.long	1117126656
	.align 4
.LC24:
	.long	1117782016
	.align 4
.LC25:
	.long	1118437376
	.align 4
.LC26:
	.long	1119092736
	.align 4
.LC27:
	.long	1119748096
	.align 4
.LC29:
	.long	991775058
	.align 4
.LC30:
	.long	1047904911
	.align 16
.LC31:
	.long	1
	.long	2
	.long	3
	.long	4
	.align 4
.LC38:
	.long	1120403456
	.align 16
.LC40:
	.long	4
	.long	4
	.long	4
	.long	4
	.text
.Letext0:
	.file 2 "C:/Users/serge/AppData/Local/Temp/opencode/toolchain/w64devkit/include/corecrt.h"
	.file 3 "C:/Users/serge/AppData/Local/Temp/opencode/toolchain/w64devkit/include/stdint.h"
	.file 4 "C:/Users/serge/AppData/Local/Temp/opencode/toolchain/w64devkit/include/stdio.h"
	.file 5 "C:/Users/serge/AppData/Local/Temp/opencode/toolchain/w64devkit/include/string.h"
	.file 6 "C:/Users/serge/AppData/Local/Temp/opencode/toolchain/w64devkit/include/stdlib.h"
	.file 7 "C:/Users/serge/AppData/Local/Temp/opencode/toolchain/w64devkit/include/errno.h"
	.file 8 "<built-in>"
	.section	.debug_info,"dr"
.Ldebug_info0:
	.long	0x11fa
	.word	0x5
	.byte	0x1
	.byte	0x8
	.secrel32	.Ldebug_abbrev0
	.uleb128 0x20
	.ascii "GNU C23 16.2.0 -masm=intel -mtune=generic -march=x86-64 -g -O2\0"
	.byte	0x1d
	.byte	0x3
	.long	0x31647
	.secrel32	.LASF0
	.secrel32	.LASF1
	.secrel32	.LLRL84
	.quad	0
	.secrel32	.Ldebug_line0
	.uleb128 0x6
	.byte	0x4
	.byte	0x4
	.ascii "float\0"
	.uleb128 0x6
	.byte	0x8
	.byte	0x4
	.ascii "double\0"
	.uleb128 0x6
	.byte	0x1
	.byte	0x6
	.ascii "char\0"
	.uleb128 0x16
	.long	0x7d
	.uleb128 0x17
	.ascii "size_t\0"
	.byte	0x2
	.byte	0x23
	.byte	0x2c
	.long	0x99
	.uleb128 0x6
	.byte	0x8
	.byte	0x7
	.ascii "long long unsigned int\0"
	.uleb128 0x6
	.byte	0x8
	.byte	0x5
	.ascii "long long int\0"
	.uleb128 0x6
	.byte	0x2
	.byte	0x7
	.ascii "short unsigned int\0"
	.uleb128 0x6
	.byte	0x4
	.byte	0x5
	.ascii "int\0"
	.uleb128 0x6
	.byte	0x4
	.byte	0x5
	.ascii "long int\0"
	.uleb128 0xa
	.long	0x7d
	.uleb128 0xa
	.long	0xda
	.uleb128 0x6
	.byte	0x4
	.byte	0x7
	.ascii "unsigned int\0"
	.uleb128 0x6
	.byte	0x4
	.byte	0x7
	.ascii "long unsigned int\0"
	.uleb128 0x6
	.byte	0x1
	.byte	0x8
	.ascii "unsigned char\0"
	.uleb128 0x6
	.byte	0x1
	.byte	0x6
	.ascii "signed char\0"
	.uleb128 0x6
	.byte	0x2
	.byte	0x5
	.ascii "short int\0"
	.uleb128 0x17
	.ascii "uint32_t\0"
	.byte	0x3
	.byte	0x28
	.byte	0x14
	.long	0xf7
	.uleb128 0x1c
	.ascii "_iobuf\0"
	.byte	0x30
	.byte	0x4
	.byte	0x21
	.byte	0xa
	.long	0x1ea
	.uleb128 0x9
	.ascii "_ptr\0"
	.byte	0x4
	.byte	0x25
	.byte	0xb
	.long	0xed
	.byte	0
	.uleb128 0x9
	.ascii "_cnt\0"
	.byte	0x4
	.byte	0x26
	.byte	0x9
	.long	0xda
	.byte	0x8
	.uleb128 0x9
	.ascii "_base\0"
	.byte	0x4
	.byte	0x27
	.byte	0xb
	.long	0xed
	.byte	0x10
	.uleb128 0x9
	.ascii "_flag\0"
	.byte	0x4
	.byte	0x28
	.byte	0x9
	.long	0xda
	.byte	0x18
	.uleb128 0x9
	.ascii "_file\0"
	.byte	0x4
	.byte	0x29
	.byte	0x9
	.long	0xda
	.byte	0x1c
	.uleb128 0x9
	.ascii "_charbuf\0"
	.byte	0x4
	.byte	0x2a
	.byte	0x9
	.long	0xda
	.byte	0x20
	.uleb128 0x9
	.ascii "_bufsiz\0"
	.byte	0x4
	.byte	0x2b
	.byte	0x9
	.long	0xda
	.byte	0x24
	.uleb128 0x9
	.ascii "_tmpfname\0"
	.byte	0x4
	.byte	0x2c
	.byte	0xb
	.long	0xed
	.byte	0x28
	.byte	0
	.uleb128 0x17
	.ascii "FILE\0"
	.byte	0x4
	.byte	0x2f
	.byte	0x19
	.long	0x15a
	.uleb128 0x16
	.long	0x6a
	.uleb128 0x6
	.byte	0x10
	.byte	0x4
	.ascii "long double\0"
	.uleb128 0x1c
	.ascii "stats\0"
	.byte	0x60
	.byte	0x1
	.byte	0x31
	.byte	0x8
	.long	0x246
	.uleb128 0x9
	.ascii "total\0"
	.byte	0x1
	.byte	0x32
	.byte	0xc
	.long	0x73
	.byte	0
	.uleb128 0x9
	.ascii "tmax\0"
	.byte	0x1
	.byte	0x33
	.byte	0xb
	.long	0x6a
	.byte	0x8
	.uleb128 0x9
	.ascii "hist\0"
	.byte	0x1
	.byte	0x34
	.byte	0x9
	.long	0x24b
	.byte	0xc
	.byte	0
	.uleb128 0x16
	.long	0x20b
	.uleb128 0x21
	.long	0xda
	.long	0x25b
	.uleb128 0x22
	.long	0x99
	.byte	0x13
	.byte	0
	.uleb128 0xd
	.ascii "fputc\0"
	.byte	0x4
	.word	0x23d
	.byte	0xf
	.long	0xda
	.long	0x279
	.uleb128 0x4
	.long	0xda
	.uleb128 0x4
	.long	0x279
	.byte	0
	.uleb128 0xa
	.long	0x1ea
	.uleb128 0x12
	.ascii "memset\0"
	.byte	0x5
	.byte	0x35
	.byte	0x12
	.long	0x2a1
	.long	0x2a1
	.uleb128 0x4
	.long	0x2a1
	.uleb128 0x4
	.long	0xda
	.uleb128 0x4
	.long	0x99
	.byte	0
	.uleb128 0x23
	.byte	0x8
	.uleb128 0xd
	.ascii "strtol\0"
	.byte	0x6
	.word	0x199
	.byte	0x10
	.long	0xe1
	.long	0x2c7
	.uleb128 0x4
	.long	0x2cc
	.uleb128 0x4
	.long	0x2d6
	.uleb128 0x4
	.long	0xda
	.byte	0
	.uleb128 0xa
	.long	0x85
	.uleb128 0x13
	.long	0x2c7
	.uleb128 0xa
	.long	0xed
	.uleb128 0x13
	.long	0x2d1
	.uleb128 0x12
	.ascii "strcmp\0"
	.byte	0x5
	.byte	0x3f
	.byte	0xf
	.long	0xda
	.long	0x2f9
	.uleb128 0x4
	.long	0x2c7
	.uleb128 0x4
	.long	0x2c7
	.byte	0
	.uleb128 0xd
	.ascii "fclose\0"
	.byte	0x4
	.word	0x21f
	.byte	0xf
	.long	0xda
	.long	0x313
	.uleb128 0x4
	.long	0x279
	.byte	0
	.uleb128 0x12
	.ascii "strerror\0"
	.byte	0x5
	.byte	0x59
	.byte	0x19
	.long	0xed
	.long	0x32e
	.uleb128 0x4
	.long	0xda
	.byte	0
	.uleb128 0x24
	.ascii "_errno\0"
	.byte	0x7
	.byte	0x11
	.byte	0x1d
	.long	0xf2
	.uleb128 0xd
	.ascii "fopen\0"
	.byte	0x4
	.word	0x23b
	.byte	0x11
	.long	0x279
	.long	0x35b
	.uleb128 0x4
	.long	0x2cc
	.uleb128 0x4
	.long	0x2cc
	.byte	0
	.uleb128 0x25
	.ascii "free\0"
	.byte	0x6
	.word	0x1c8
	.byte	0x10
	.long	0x36f
	.uleb128 0x4
	.long	0x2a1
	.byte	0
	.uleb128 0x26
	.ascii "fprintf\0"
	.byte	0x4
	.word	0x15a
	.byte	0x5
	.ascii "__mingw_fprintf\0"
	.long	0xda
	.long	0x3a0
	.uleb128 0x4
	.long	0x279
	.uleb128 0x4
	.long	0x2c7
	.uleb128 0x27
	.byte	0
	.uleb128 0xd
	.ascii "malloc\0"
	.byte	0x6
	.word	0x1c9
	.byte	0x11
	.long	0x2a1
	.long	0x3ba
	.uleb128 0x4
	.long	0x99
	.byte	0
	.uleb128 0xd
	.ascii "calloc\0"
	.byte	0x6
	.word	0x1c7
	.byte	0x11
	.long	0x2a1
	.long	0x3d9
	.uleb128 0x4
	.long	0x99
	.uleb128 0x4
	.long	0x99
	.byte	0
	.uleb128 0x12
	.ascii "__acrt_iob_func\0"
	.byte	0x4
	.byte	0x65
	.byte	0x17
	.long	0x279
	.long	0x3fb
	.uleb128 0x4
	.long	0xf7
	.byte	0
	.uleb128 0x28
	.ascii "main\0"
	.byte	0x1
	.byte	0xe2
	.byte	0x5
	.long	0xda
	.quad	.LFB35
	.quad	.LFE35-.LFB35
	.uleb128 0x1
	.byte	0x9c
	.long	0xb53
	.uleb128 0x5
	.ascii "argc\0"
	.byte	0xe2
	.byte	0xe
	.long	0xda
	.secrel32	.LLST48
	.secrel32	.LVUS48
	.uleb128 0x5
	.ascii "argv\0"
	.byte	0xe2
	.byte	0x1b
	.long	0x2d1
	.secrel32	.LLST49
	.secrel32	.LVUS49
	.uleb128 0x18
	.ascii "n\0"
	.byte	0xe3
	.byte	0x9
	.long	0xda
	.uleb128 0x3
	.byte	0x91
	.sleb128 -232
	.uleb128 0x18
	.ascii "steps\0"
	.byte	0xe4
	.byte	0x9
	.long	0xda
	.uleb128 0x3
	.byte	0x91
	.sleb128 -228
	.uleb128 0x29
	.secrel32	.LASF2
	.byte	0x1
	.byte	0xe5
	.byte	0x11
	.long	0x2c7
	.secrel32	.LLST50
	.secrel32	.LVUS50
	.uleb128 0x3
	.ascii "rc\0"
	.byte	0xe7
	.byte	0x9
	.long	0xda
	.secrel32	.LLST51
	.secrel32	.LVUS51
	.uleb128 0x3
	.ascii "cells\0"
	.byte	0xef
	.byte	0xc
	.long	0x8a
	.secrel32	.LLST52
	.secrel32	.LVUS52
	.uleb128 0x3
	.ascii "cur\0"
	.byte	0xf0
	.byte	0xc
	.long	0xb53
	.secrel32	.LLST53
	.secrel32	.LVUS53
	.uleb128 0x3
	.ascii "next\0"
	.byte	0xf1
	.byte	0xc
	.long	0xb53
	.secrel32	.LLST54
	.secrel32	.LVUS54
	.uleb128 0x3
	.ascii "alpha\0"
	.byte	0xf2
	.byte	0xc
	.long	0xb53
	.secrel32	.LLST55
	.secrel32	.LVUS55
	.uleb128 0x3
	.ascii "out\0"
	.byte	0xfe
	.byte	0xb
	.long	0x279
	.secrel32	.LLST56
	.secrel32	.LVUS56
	.uleb128 0x2a
	.ascii "st\0"
	.byte	0x1
	.word	0x10e
	.byte	0x12
	.long	0x20b
	.uleb128 0x3
	.byte	0x91
	.sleb128 -224
	.uleb128 0x2b
	.secrel32	.LLRL75
	.long	0x690
	.uleb128 0x1d
	.ascii "s\0"
	.word	0x10f
	.byte	0xe
	.long	0xda
	.secrel32	.LLST76
	.secrel32	.LVUS76
	.uleb128 0x7
	.secrel32	.LLRL77
	.uleb128 0x1d
	.ascii "tmp\0"
	.word	0x112
	.byte	0x10
	.long	0xb53
	.secrel32	.LLST78
	.secrel32	.LVUS78
	.uleb128 0x2c
	.long	0xd9c
	.quad	.LBI93
	.byte	.LVU509
	.secrel32	.LLRL79
	.byte	0x1
	.word	0x11a
	.byte	0xd
	.long	0x608
	.uleb128 0xc
	.long	0xdae
	.secrel32	.LLST80
	.secrel32	.LVUS80
	.uleb128 0xc
	.long	0xdb7
	.secrel32	.LLST81
	.secrel32	.LVUS81
	.uleb128 0xc
	.long	0xdc6
	.secrel32	.LLST82
	.secrel32	.LVUS82
	.uleb128 0x2d
	.long	0xdcf
	.quad	.LBB95
	.quad	.LBE95-.LBB95
	.long	0x5bb
	.uleb128 0xe
	.long	0xdd0
	.secrel32	.LLST83
	.secrel32	.LVUS83
	.uleb128 0xf
	.quad	.LVL140
	.long	0x36f
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x52
	.uleb128 0x2
	.byte	0x73
	.sleb128 0
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x51
	.uleb128 0x9
	.byte	0x3
	.quad	.LC46
	.byte	0
	.byte	0
	.uleb128 0x2
	.quad	.LVL138
	.long	0x36f
	.long	0x5ee
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x52
	.uleb128 0x2
	.byte	0x73
	.sleb128 0
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x51
	.uleb128 0x9
	.byte	0x3
	.quad	.LC45
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x58
	.uleb128 0x2
	.byte	0x75
	.sleb128 0
	.uleb128 0x1
	.uleb128 0x2
	.byte	0x77
	.sleb128 32
	.uleb128 0x3
	.byte	0xa5
	.uleb128 0x17
	.uleb128 0x73
	.byte	0
	.uleb128 0xf
	.quad	.LVL142
	.long	0x25b
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x52
	.uleb128 0x1
	.byte	0x3a
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x51
	.uleb128 0x2
	.byte	0x73
	.sleb128 0
	.byte	0
	.byte	0
	.uleb128 0x2
	.quad	.LVL134
	.long	0xfc8
	.long	0x632
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x52
	.uleb128 0x2
	.byte	0x7c
	.sleb128 0
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x51
	.uleb128 0x2
	.byte	0x76
	.sleb128 0
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x58
	.uleb128 0x2
	.byte	0x7f
	.sleb128 0
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x59
	.uleb128 0x2
	.byte	0x7d
	.sleb128 0
	.byte	0
	.uleb128 0x2
	.quad	.LVL135
	.long	0xf3a
	.long	0x650
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x52
	.uleb128 0x2
	.byte	0x76
	.sleb128 0
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x51
	.uleb128 0x2
	.byte	0x7d
	.sleb128 0
	.byte	0
	.uleb128 0x2
	.quad	.LVL136
	.long	0xe98
	.long	0x66e
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x52
	.uleb128 0x2
	.byte	0x76
	.sleb128 0
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x51
	.uleb128 0x2
	.byte	0x7d
	.sleb128 0
	.byte	0
	.uleb128 0xf
	.quad	.LVL137
	.long	0xde0
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x52
	.uleb128 0x2
	.byte	0x76
	.sleb128 0
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x51
	.uleb128 0x2
	.byte	0x7d
	.sleb128 0
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x58
	.uleb128 0x2
	.byte	0x78
	.sleb128 0
	.byte	0
	.byte	0
	.byte	0
	.uleb128 0x2e
	.long	0xb5d
	.quad	.LBI61
	.byte	.LVU335
	.secrel32	.LLRL57
	.byte	0x1
	.byte	0xe7
	.byte	0xe
	.long	0x818
	.uleb128 0xc
	.long	0xb73
	.secrel32	.LLST58
	.secrel32	.LVUS58
	.uleb128 0xc
	.long	0xb7f
	.secrel32	.LLST59
	.secrel32	.LVUS59
	.uleb128 0xc
	.long	0xb8b
	.secrel32	.LLST60
	.secrel32	.LVUS60
	.uleb128 0xc
	.long	0xb94
	.secrel32	.LLST61
	.secrel32	.LVUS61
	.uleb128 0xc
	.long	0xba1
	.secrel32	.LLST62
	.secrel32	.LVUS62
	.uleb128 0x14
	.long	0xbad
	.secrel32	.LLRL63
	.uleb128 0xe
	.long	0xbae
	.secrel32	.LLST64
	.secrel32	.LVUS64
	.uleb128 0x2
	.quad	.LVL81
	.long	0xbbe
	.long	0x719
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x51
	.uleb128 0x3
	.byte	0x91
	.sleb128 -232
	.byte	0
	.uleb128 0x2
	.quad	.LVL85
	.long	0x2db
	.long	0x73e
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x52
	.uleb128 0x2
	.byte	0x76
	.sleb128 0
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x51
	.uleb128 0x9
	.byte	0x3
	.quad	.LC32
	.byte	0
	.uleb128 0x2
	.quad	.LVL86
	.long	0x2db
	.long	0x763
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x52
	.uleb128 0x2
	.byte	0x76
	.sleb128 0
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x51
	.uleb128 0x9
	.byte	0x3
	.quad	.LC33
	.byte	0
	.uleb128 0x2
	.quad	.LVL89
	.long	0xbbe
	.long	0x77c
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x51
	.uleb128 0x3
	.byte	0x91
	.sleb128 -228
	.byte	0
	.uleb128 0x2
	.quad	.LVL95
	.long	0x2db
	.long	0x7a1
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x52
	.uleb128 0x2
	.byte	0x76
	.sleb128 0
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x51
	.uleb128 0x9
	.byte	0x3
	.quad	.LC34
	.byte	0
	.uleb128 0x2
	.quad	.LVL149
	.long	0x2db
	.long	0x7c6
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x52
	.uleb128 0x2
	.byte	0x76
	.sleb128 0
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x51
	.uleb128 0x9
	.byte	0x3
	.quad	.LC35
	.byte	0
	.uleb128 0x2
	.quad	.LVL150
	.long	0x2db
	.long	0x7eb
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x52
	.uleb128 0x2
	.byte	0x76
	.sleb128 0
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x51
	.uleb128 0x9
	.byte	0x3
	.quad	.LC36
	.byte	0
	.uleb128 0x2
	.quad	.LVL152
	.long	0x3d9
	.long	0x802
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x52
	.uleb128 0x1
	.byte	0x31
	.byte	0
	.uleb128 0xf
	.quad	.LVL153
	.long	0xc6b
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x51
	.uleb128 0x2
	.byte	0x73
	.sleb128 0
	.byte	0
	.byte	0
	.byte	0
	.uleb128 0x1e
	.long	0x115b
	.secrel32	.LLRL65
	.byte	0xfb
	.long	0x87d
	.uleb128 0x15
	.long	0x1170
	.uleb128 0x15
	.long	0x117d
	.uleb128 0xe
	.long	0x118a
	.secrel32	.LLST66
	.secrel32	.LVUS66
	.uleb128 0x14
	.long	0x1197
	.secrel32	.LLRL67
	.uleb128 0x2f
	.long	0x1198
	.uleb128 0x30
	.long	0x11a3
	.quad	.LBI77
	.byte	.LVU414
	.secrel32	.LLRL68
	.byte	0x1
	.byte	0x43
	.byte	0x15
	.uleb128 0xc
	.long	0x11b7
	.secrel32	.LLST69
	.secrel32	.LVUS69
	.uleb128 0xe
	.long	0x11c4
	.secrel32	.LLST70
	.secrel32	.LVUS70
	.byte	0
	.byte	0
	.byte	0
	.uleb128 0x1e
	.long	0x111b
	.secrel32	.LLRL71
	.byte	0xfc
	.long	0x8c4
	.uleb128 0x15
	.long	0x1132
	.uleb128 0x15
	.long	0x113b
	.uleb128 0x14
	.long	0x1144
	.secrel32	.LLRL71
	.uleb128 0xe
	.long	0x1145
	.secrel32	.LLST72
	.secrel32	.LVUS72
	.uleb128 0x14
	.long	0x114e
	.secrel32	.LLRL73
	.uleb128 0xe
	.long	0x114f
	.secrel32	.LLST74
	.secrel32	.LVUS74
	.byte	0
	.byte	0
	.byte	0
	.uleb128 0x10
	.quad	.LVL77
	.long	0x11d3
	.uleb128 0x2
	.quad	.LVL91
	.long	0x3d9
	.long	0x8e8
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x52
	.uleb128 0x1
	.byte	0x32
	.byte	0
	.uleb128 0x2
	.quad	.LVL92
	.long	0xc6b
	.long	0x900
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x51
	.uleb128 0x2
	.byte	0x73
	.sleb128 0
	.byte	0
	.uleb128 0x2
	.quad	.LVL102
	.long	0x3ba
	.long	0x91d
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x52
	.uleb128 0x2
	.byte	0x74
	.sleb128 0
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x51
	.uleb128 0x1
	.byte	0x34
	.byte	0
	.uleb128 0x2
	.quad	.LVL105
	.long	0x3ba
	.long	0x93c
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x52
	.uleb128 0x4
	.byte	0x73
	.sleb128 0
	.byte	0x12
	.byte	0x1e
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x51
	.uleb128 0x1
	.byte	0x34
	.byte	0
	.uleb128 0x2
	.quad	.LVL107
	.long	0x3a0
	.long	0x954
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x52
	.uleb128 0x2
	.byte	0x74
	.sleb128 0
	.byte	0
	.uleb128 0x2
	.quad	.LVL124
	.long	0x3d9
	.long	0x96b
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x52
	.uleb128 0x1
	.byte	0x31
	.byte	0
	.uleb128 0x2
	.quad	.LVL126
	.long	0x33d
	.long	0x990
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x52
	.uleb128 0x2
	.byte	0x75
	.sleb128 0
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x51
	.uleb128 0x9
	.byte	0x3
	.quad	.LC41
	.byte	0
	.uleb128 0x2
	.quad	.LVL128
	.long	0x36f
	.long	0x9c9
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x52
	.uleb128 0x2
	.byte	0x73
	.sleb128 0
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x51
	.uleb128 0x9
	.byte	0x3
	.quad	.LC43
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x58
	.uleb128 0x2
	.byte	0x7d
	.sleb128 0
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x59
	.uleb128 0x2
	.byte	0x7e
	.sleb128 0
	.uleb128 0x1
	.uleb128 0x2
	.byte	0x77
	.sleb128 32
	.uleb128 0x3
	.byte	0xa
	.word	0x3039
	.byte	0
	.uleb128 0x2
	.quad	.LVL129
	.long	0x11e2
	.long	0x9f9
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x52
	.uleb128 0x9
	.byte	0x3
	.quad	.LC44
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x51
	.uleb128 0x1
	.byte	0x31
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x58
	.uleb128 0x2
	.byte	0x8
	.byte	0x29
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x59
	.uleb128 0x2
	.byte	0x73
	.sleb128 0
	.byte	0
	.uleb128 0x2
	.quad	.LVL143
	.long	0x3d9
	.long	0xa10
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x52
	.uleb128 0x1
	.byte	0x31
	.byte	0
	.uleb128 0x2
	.quad	.LVL144
	.long	0x2f9
	.long	0xa28
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x52
	.uleb128 0x2
	.byte	0x73
	.sleb128 0
	.byte	0
	.uleb128 0x2
	.quad	.LVL145
	.long	0x35b
	.long	0xa40
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x52
	.uleb128 0x2
	.byte	0x76
	.sleb128 0
	.byte	0
	.uleb128 0x2
	.quad	.LVL146
	.long	0x35b
	.long	0xa58
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x52
	.uleb128 0x2
	.byte	0x7c
	.sleb128 0
	.byte	0
	.uleb128 0x2
	.quad	.LVL147
	.long	0x35b
	.long	0xa70
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x52
	.uleb128 0x2
	.byte	0x7f
	.sleb128 0
	.byte	0
	.uleb128 0x10
	.quad	.LVL155
	.long	0x32e
	.uleb128 0x10
	.quad	.LVL156
	.long	0x313
	.uleb128 0x2
	.quad	.LVL158
	.long	0x3d9
	.long	0xaa1
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x52
	.uleb128 0x1
	.byte	0x32
	.byte	0
	.uleb128 0x2
	.quad	.LVL159
	.long	0x36f
	.long	0xacc
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x51
	.uleb128 0x9
	.byte	0x3
	.quad	.LC42
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x58
	.uleb128 0x2
	.byte	0x75
	.sleb128 0
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x59
	.uleb128 0x2
	.byte	0x73
	.sleb128 0
	.byte	0
	.uleb128 0x2
	.quad	.LVL160
	.long	0x35b
	.long	0xae4
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x52
	.uleb128 0x2
	.byte	0x7c
	.sleb128 0
	.byte	0
	.uleb128 0x2
	.quad	.LVL161
	.long	0x35b
	.long	0xafc
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x52
	.uleb128 0x2
	.byte	0x76
	.sleb128 0
	.byte	0
	.uleb128 0x2
	.quad	.LVL162
	.long	0x35b
	.long	0xb14
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x52
	.uleb128 0x2
	.byte	0x7f
	.sleb128 0
	.byte	0
	.uleb128 0x2
	.quad	.LVL166
	.long	0x3d9
	.long	0xb2b
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x52
	.uleb128 0x1
	.byte	0x32
	.byte	0
	.uleb128 0xf
	.quad	.LVL167
	.long	0x36f
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x51
	.uleb128 0x9
	.byte	0x3
	.quad	.LC37
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x58
	.uleb128 0x2
	.byte	0x7d
	.sleb128 0
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x59
	.uleb128 0x2
	.byte	0x7d
	.sleb128 0
	.byte	0
	.byte	0
	.uleb128 0xa
	.long	0x6a
	.uleb128 0x13
	.long	0xb53
	.uleb128 0x1f
	.ascii "parse_args\0"
	.byte	0xc8
	.byte	0xc
	.long	0xda
	.long	0xbb9
	.uleb128 0x8
	.ascii "argc\0"
	.byte	0xc8
	.byte	0x1b
	.long	0xda
	.uleb128 0x8
	.ascii "argv\0"
	.byte	0xc8
	.byte	0x28
	.long	0x2d1
	.uleb128 0x8
	.ascii "n\0"
	.byte	0xc8
	.byte	0x33
	.long	0xf2
	.uleb128 0x8
	.ascii "steps\0"
	.byte	0xc8
	.byte	0x3b
	.long	0xf2
	.uleb128 0x31
	.secrel32	.LASF2
	.byte	0x1
	.byte	0xc9
	.byte	0x24
	.long	0xbb9
	.uleb128 0x11
	.uleb128 0xb
	.ascii "k\0"
	.byte	0xca
	.byte	0xe
	.long	0xda
	.byte	0
	.byte	0
	.uleb128 0xa
	.long	0x2c7
	.uleb128 0x19
	.ascii "parse_int\0"
	.byte	0xbc
	.byte	0xc
	.long	0xda
	.quad	.LFB33
	.quad	.LFE33-.LFB33
	.uleb128 0x1
	.byte	0x9c
	.long	0xc6b
	.uleb128 0x5
	.ascii "text\0"
	.byte	0xbc
	.byte	0x22
	.long	0x2c7
	.secrel32	.LLST36
	.secrel32	.LVUS36
	.uleb128 0x5
	.ascii "value\0"
	.byte	0xbc
	.byte	0x2d
	.long	0xf2
	.secrel32	.LLST37
	.secrel32	.LVUS37
	.uleb128 0x18
	.ascii "end\0"
	.byte	0xbd
	.byte	0xb
	.long	0xed
	.uleb128 0x2
	.byte	0x91
	.sleb128 -56
	.uleb128 0x3
	.ascii "v\0"
	.byte	0xbf
	.byte	0xa
	.long	0xe1
	.secrel32	.LLST38
	.secrel32	.LVUS38
	.uleb128 0x10
	.quad	.LVL55
	.long	0x32e
	.uleb128 0x2
	.quad	.LVL56
	.long	0x2a3
	.long	0xc5d
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x52
	.uleb128 0x2
	.byte	0x73
	.sleb128 0
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x51
	.uleb128 0x2
	.byte	0x91
	.sleb128 -56
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x58
	.uleb128 0x1
	.byte	0x3a
	.byte	0
	.uleb128 0x10
	.quad	.LVL58
	.long	0x32e
	.byte	0
	.uleb128 0x1a
	.ascii "usage\0"
	.byte	0xb2
	.quad	.LFB32
	.quad	.LFE32-.LFB32
	.uleb128 0x1
	.byte	0x9c
	.long	0xd9c
	.uleb128 0x5
	.ascii "f\0"
	.byte	0xb2
	.byte	0x19
	.long	0x279
	.secrel32	.LLST34
	.secrel32	.LVUS34
	.uleb128 0x5
	.ascii "prog\0"
	.byte	0xb2
	.byte	0x28
	.long	0x2c7
	.secrel32	.LLST35
	.secrel32	.LVUS35
	.uleb128 0x2
	.quad	.LVL48
	.long	0x36f
	.long	0xcda
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x52
	.uleb128 0x2
	.byte	0x73
	.sleb128 0
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x51
	.uleb128 0x9
	.byte	0x3
	.quad	.LC4
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x58
	.uleb128 0x3
	.byte	0xa3
	.uleb128 0x1
	.byte	0x51
	.byte	0
	.uleb128 0x2
	.quad	.LVL49
	.long	0x36f
	.long	0xd0b
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x52
	.uleb128 0x2
	.byte	0x73
	.sleb128 0
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x51
	.uleb128 0x9
	.byte	0x3
	.quad	.LC5
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x58
	.uleb128 0x1
	.byte	0x38
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x59
	.uleb128 0x3
	.byte	0xa
	.word	0x1000
	.byte	0
	.uleb128 0x2
	.quad	.LVL50
	.long	0x36f
	.long	0xd3e
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x52
	.uleb128 0x2
	.byte	0x73
	.sleb128 0
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x51
	.uleb128 0x9
	.byte	0x3
	.quad	.LC6
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x58
	.uleb128 0x1
	.byte	0x3a
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x59
	.uleb128 0x5
	.byte	0xc
	.long	0x186a0
	.byte	0
	.uleb128 0x2
	.quad	.LVL51
	.long	0x11e2
	.long	0xd6e
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x52
	.uleb128 0x9
	.byte	0x3
	.quad	.LC7
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x51
	.uleb128 0x1
	.byte	0x31
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x58
	.uleb128 0x2
	.byte	0x8
	.byte	0x3e
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x59
	.uleb128 0x2
	.byte	0x73
	.sleb128 0
	.byte	0
	.uleb128 0x32
	.quad	.LVL53
	.long	0x11e2
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x52
	.uleb128 0x9
	.byte	0x3
	.quad	.LC8
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x51
	.uleb128 0x1
	.byte	0x31
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x58
	.uleb128 0x2
	.byte	0x8
	.byte	0x35
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x59
	.uleb128 0x3
	.byte	0xa3
	.uleb128 0x1
	.byte	0x52
	.byte	0
	.byte	0
	.uleb128 0x1b
	.ascii "print_stats\0"
	.byte	0xab
	.long	0xddb
	.uleb128 0x8
	.ascii "f\0"
	.byte	0xab
	.byte	0x1f
	.long	0x279
	.uleb128 0x8
	.ascii "step_no\0"
	.byte	0xab
	.byte	0x26
	.long	0xda
	.uleb128 0x8
	.ascii "s\0"
	.byte	0xab
	.byte	0x43
	.long	0xddb
	.uleb128 0x11
	.uleb128 0xb
	.ascii "b\0"
	.byte	0xad
	.byte	0xe
	.long	0xda
	.byte	0
	.byte	0
	.uleb128 0xa
	.long	0x246
	.uleb128 0x1a
	.ascii "temperature_hist\0"
	.byte	0x89
	.quad	.LFB30
	.quad	.LFE30-.LFB30
	.uleb128 0x1
	.byte	0x9c
	.long	0xe8e
	.uleb128 0x5
	.ascii "t\0"
	.byte	0x89
	.byte	0x2b
	.long	0xe8e
	.secrel32	.LLST39
	.secrel32	.LVUS39
	.uleb128 0x5
	.ascii "n\0"
	.byte	0x89
	.byte	0x32
	.long	0xda
	.secrel32	.LLST40
	.secrel32	.LVUS40
	.uleb128 0x5
	.ascii "hist\0"
	.byte	0x89
	.byte	0x3a
	.long	0xf2
	.secrel32	.LLST41
	.secrel32	.LVUS41
	.uleb128 0x7
	.secrel32	.LLRL42
	.uleb128 0x3
	.ascii "j\0"
	.byte	0x8c
	.byte	0xe
	.long	0xda
	.secrel32	.LLST43
	.secrel32	.LVUS43
	.uleb128 0x7
	.secrel32	.LLRL44
	.uleb128 0x3
	.ascii "i\0"
	.byte	0x8d
	.byte	0x12
	.long	0xda
	.secrel32	.LLST45
	.secrel32	.LVUS45
	.uleb128 0x7
	.secrel32	.LLRL46
	.uleb128 0x3
	.ascii "v\0"
	.byte	0x8e
	.byte	0x13
	.long	0x6a
	.secrel32	.LLST47
	.secrel32	.LVUS47
	.uleb128 0xb
	.ascii "b\0"
	.byte	0x8f
	.byte	0x11
	.long	0xda
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.uleb128 0xa
	.long	0x1f7
	.uleb128 0x13
	.long	0xe8e
	.uleb128 0x19
	.ascii "max_temp\0"
	.byte	0x7a
	.byte	0xe
	.long	0x6a
	.quad	.LFB29
	.quad	.LFE29-.LFB29
	.uleb128 0x1
	.byte	0x9c
	.long	0xf3a
	.uleb128 0x5
	.ascii "t\0"
	.byte	0x7a
	.byte	0x24
	.long	0xe8e
	.secrel32	.LLST25
	.secrel32	.LVUS25
	.uleb128 0x5
	.ascii "n\0"
	.byte	0x7a
	.byte	0x2b
	.long	0xda
	.secrel32	.LLST26
	.secrel32	.LVUS26
	.uleb128 0x3
	.ascii "tmax\0"
	.byte	0x7b
	.byte	0xb
	.long	0x6a
	.secrel32	.LLST27
	.secrel32	.LVUS27
	.uleb128 0x7
	.secrel32	.LLRL28
	.uleb128 0x3
	.ascii "j\0"
	.byte	0x7d
	.byte	0xe
	.long	0xda
	.secrel32	.LLST29
	.secrel32	.LVUS29
	.uleb128 0x7
	.secrel32	.LLRL30
	.uleb128 0x3
	.ascii "i\0"
	.byte	0x7e
	.byte	0x12
	.long	0xda
	.secrel32	.LLST31
	.secrel32	.LVUS31
	.uleb128 0x7
	.secrel32	.LLRL32
	.uleb128 0x3
	.ascii "v\0"
	.byte	0x7f
	.byte	0x13
	.long	0x6a
	.secrel32	.LLST33
	.secrel32	.LVUS33
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.uleb128 0x19
	.ascii "total_heat\0"
	.byte	0x6e
	.byte	0xf
	.long	0x73
	.quad	.LFB28
	.quad	.LFE28-.LFB28
	.uleb128 0x1
	.byte	0x9c
	.long	0xfc8
	.uleb128 0x5
	.ascii "t\0"
	.byte	0x6e
	.byte	0x27
	.long	0xe8e
	.secrel32	.LLST18
	.secrel32	.LVUS18
	.uleb128 0x5
	.ascii "n\0"
	.byte	0x6e
	.byte	0x2e
	.long	0xda
	.secrel32	.LLST19
	.secrel32	.LVUS19
	.uleb128 0x3
	.ascii "total\0"
	.byte	0x6f
	.byte	0xc
	.long	0x73
	.secrel32	.LLST20
	.secrel32	.LVUS20
	.uleb128 0x7
	.secrel32	.LLRL21
	.uleb128 0x3
	.ascii "j\0"
	.byte	0x71
	.byte	0xe
	.long	0xda
	.secrel32	.LLST22
	.secrel32	.LVUS22
	.uleb128 0x7
	.secrel32	.LLRL23
	.uleb128 0x3
	.ascii "i\0"
	.byte	0x72
	.byte	0x12
	.long	0xda
	.secrel32	.LLST24
	.secrel32	.LVUS24
	.byte	0
	.byte	0
	.byte	0
	.uleb128 0x1a
	.ascii "step\0"
	.byte	0x51
	.quad	.LFB27
	.quad	.LFE27-.LFB27
	.uleb128 0x1
	.byte	0x9c
	.long	0x111b
	.uleb128 0x5
	.ascii "cur\0"
	.byte	0x51
	.byte	0x28
	.long	0xe93
	.secrel32	.LLST0
	.secrel32	.LVUS0
	.uleb128 0x5
	.ascii "next\0"
	.byte	0x51
	.byte	0x3d
	.long	0xb58
	.secrel32	.LLST1
	.secrel32	.LVUS1
	.uleb128 0x5
	.ascii "alpha\0"
	.byte	0x52
	.byte	0x28
	.long	0xe93
	.secrel32	.LLST2
	.secrel32	.LVUS2
	.uleb128 0x5
	.ascii "n\0"
	.byte	0x52
	.byte	0x33
	.long	0xda
	.secrel32	.LLST3
	.secrel32	.LVUS3
	.uleb128 0x7
	.secrel32	.LLRL4
	.uleb128 0x3
	.ascii "i\0"
	.byte	0x53
	.byte	0xe
	.long	0xda
	.secrel32	.LLST5
	.secrel32	.LVUS5
	.uleb128 0x7
	.secrel32	.LLRL6
	.uleb128 0x3
	.ascii "j\0"
	.byte	0x54
	.byte	0x12
	.long	0xda
	.secrel32	.LLST7
	.secrel32	.LVUS7
	.uleb128 0x7
	.secrel32	.LLRL8
	.uleb128 0xb
	.ascii "k\0"
	.byte	0x55
	.byte	0x14
	.long	0x8a
	.uleb128 0x3
	.ascii "am\0"
	.byte	0x57
	.byte	0x13
	.long	0x6a
	.secrel32	.LLST9
	.secrel32	.LVUS9
	.uleb128 0x3
	.ascii "an\0"
	.byte	0x58
	.byte	0x13
	.long	0x6a
	.secrel32	.LLST10
	.secrel32	.LVUS10
	.uleb128 0x3
	.ascii "as\0"
	.byte	0x59
	.byte	0x13
	.long	0x6a
	.secrel32	.LLST11
	.secrel32	.LVUS11
	.uleb128 0x3
	.ascii "aw\0"
	.byte	0x5a
	.byte	0x13
	.long	0x6a
	.secrel32	.LLST12
	.secrel32	.LVUS12
	.uleb128 0x3
	.ascii "ae\0"
	.byte	0x5b
	.byte	0x13
	.long	0x6a
	.secrel32	.LLST13
	.secrel32	.LVUS13
	.uleb128 0xb
	.ascii "cn\0"
	.byte	0x5d
	.byte	0x13
	.long	0x6a
	.uleb128 0x3
	.ascii "cs\0"
	.byte	0x5e
	.byte	0x13
	.long	0x6a
	.secrel32	.LLST14
	.secrel32	.LVUS14
	.uleb128 0x3
	.ascii "cw\0"
	.byte	0x5f
	.byte	0x13
	.long	0x6a
	.secrel32	.LLST15
	.secrel32	.LVUS15
	.uleb128 0x3
	.ascii "ce\0"
	.byte	0x60
	.byte	0x13
	.long	0x6a
	.secrel32	.LLST16
	.secrel32	.LVUS16
	.uleb128 0x3
	.ascii "v\0"
	.byte	0x61
	.byte	0x13
	.long	0x6a
	.secrel32	.LLST17
	.secrel32	.LVUS17
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.uleb128 0x1b
	.ascii "init_temperature\0"
	.byte	0x46
	.long	0x115b
	.uleb128 0x8
	.ascii "t\0"
	.byte	0x46
	.byte	0x25
	.long	0xb53
	.uleb128 0x8
	.ascii "n\0"
	.byte	0x46
	.byte	0x2c
	.long	0xda
	.uleb128 0x11
	.uleb128 0xb
	.ascii "i\0"
	.byte	0x47
	.byte	0xe
	.long	0xda
	.uleb128 0x11
	.uleb128 0xb
	.ascii "j\0"
	.byte	0x48
	.byte	0x12
	.long	0xda
	.byte	0
	.byte	0
	.byte	0
	.uleb128 0x1b
	.ascii "init_materials\0"
	.byte	0x40
	.long	0x11a3
	.uleb128 0x8
	.ascii "alpha\0"
	.byte	0x40
	.byte	0x23
	.long	0xb53
	.uleb128 0x8
	.ascii "cells\0"
	.byte	0x40
	.byte	0x31
	.long	0x8a
	.uleb128 0xb
	.ascii "state\0"
	.byte	0x41
	.byte	0xe
	.long	0x149
	.uleb128 0x11
	.uleb128 0xb
	.ascii "k\0"
	.byte	0x42
	.byte	0x11
	.long	0x8a
	.byte	0
	.byte	0
	.uleb128 0x1f
	.ascii "rng_next\0"
	.byte	0x37
	.byte	0x11
	.long	0x149
	.long	0x11ce
	.uleb128 0x8
	.ascii "state\0"
	.byte	0x37
	.byte	0x24
	.long	0x11ce
	.uleb128 0xb
	.ascii "x\0"
	.byte	0x38
	.byte	0xe
	.long	0x149
	.byte	0
	.uleb128 0xa
	.long	0x149
	.uleb128 0x33
	.ascii "__main\0"
	.ascii "__main\0"
	.uleb128 0x34
	.ascii "fwrite\0"
	.ascii "__builtin_fwrite\0"
	.byte	0x8
	.byte	0
	.byte	0
	.section	.debug_abbrev,"dr"
.Ldebug_abbrev0:
	.uleb128 0x1
	.uleb128 0x49
	.byte	0
	.uleb128 0x2
	.uleb128 0x18
	.uleb128 0x7e
	.uleb128 0x18
	.byte	0
	.byte	0
	.uleb128 0x2
	.uleb128 0x48
	.byte	0x1
	.uleb128 0x7d
	.uleb128 0x1
	.uleb128 0x7f
	.uleb128 0x13
	.uleb128 0x1
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x3
	.uleb128 0x34
	.byte	0
	.uleb128 0x3
	.uleb128 0x8
	.uleb128 0x3a
	.uleb128 0x21
	.sleb128 1
	.uleb128 0x3b
	.uleb128 0xb
	.uleb128 0x39
	.uleb128 0xb
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x2
	.uleb128 0x17
	.uleb128 0x2137
	.uleb128 0x17
	.byte	0
	.byte	0
	.uleb128 0x4
	.uleb128 0x5
	.byte	0
	.uleb128 0x49
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x5
	.uleb128 0x5
	.byte	0
	.uleb128 0x3
	.uleb128 0x8
	.uleb128 0x3a
	.uleb128 0x21
	.sleb128 1
	.uleb128 0x3b
	.uleb128 0xb
	.uleb128 0x39
	.uleb128 0xb
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x2
	.uleb128 0x17
	.uleb128 0x2137
	.uleb128 0x17
	.byte	0
	.byte	0
	.uleb128 0x6
	.uleb128 0x24
	.byte	0
	.uleb128 0xb
	.uleb128 0xb
	.uleb128 0x3e
	.uleb128 0xb
	.uleb128 0x3
	.uleb128 0x8
	.byte	0
	.byte	0
	.uleb128 0x7
	.uleb128 0xb
	.byte	0x1
	.uleb128 0x55
	.uleb128 0x17
	.byte	0
	.byte	0
	.uleb128 0x8
	.uleb128 0x5
	.byte	0
	.uleb128 0x3
	.uleb128 0x8
	.uleb128 0x3a
	.uleb128 0x21
	.sleb128 1
	.uleb128 0x3b
	.uleb128 0xb
	.uleb128 0x39
	.uleb128 0xb
	.uleb128 0x49
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x9
	.uleb128 0xd
	.byte	0
	.uleb128 0x3
	.uleb128 0x8
	.uleb128 0x3a
	.uleb128 0xb
	.uleb128 0x3b
	.uleb128 0xb
	.uleb128 0x39
	.uleb128 0xb
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x38
	.uleb128 0xb
	.byte	0
	.byte	0
	.uleb128 0xa
	.uleb128 0xf
	.byte	0
	.uleb128 0xb
	.uleb128 0x21
	.sleb128 8
	.uleb128 0x49
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0xb
	.uleb128 0x34
	.byte	0
	.uleb128 0x3
	.uleb128 0x8
	.uleb128 0x3a
	.uleb128 0x21
	.sleb128 1
	.uleb128 0x3b
	.uleb128 0xb
	.uleb128 0x39
	.uleb128 0xb
	.uleb128 0x49
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0xc
	.uleb128 0x5
	.byte	0
	.uleb128 0x31
	.uleb128 0x13
	.uleb128 0x2
	.uleb128 0x17
	.uleb128 0x2137
	.uleb128 0x17
	.byte	0
	.byte	0
	.uleb128 0xd
	.uleb128 0x2e
	.byte	0x1
	.uleb128 0x3f
	.uleb128 0x19
	.uleb128 0x3
	.uleb128 0x8
	.uleb128 0x3a
	.uleb128 0xb
	.uleb128 0x3b
	.uleb128 0x5
	.uleb128 0x39
	.uleb128 0xb
	.uleb128 0x27
	.uleb128 0x19
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x3c
	.uleb128 0x19
	.uleb128 0x1
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0xe
	.uleb128 0x34
	.byte	0
	.uleb128 0x31
	.uleb128 0x13
	.uleb128 0x2
	.uleb128 0x17
	.uleb128 0x2137
	.uleb128 0x17
	.byte	0
	.byte	0
	.uleb128 0xf
	.uleb128 0x48
	.byte	0x1
	.uleb128 0x7d
	.uleb128 0x1
	.uleb128 0x7f
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x10
	.uleb128 0x48
	.byte	0
	.uleb128 0x7d
	.uleb128 0x1
	.uleb128 0x7f
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x11
	.uleb128 0xb
	.byte	0x1
	.byte	0
	.byte	0
	.uleb128 0x12
	.uleb128 0x2e
	.byte	0x1
	.uleb128 0x3f
	.uleb128 0x19
	.uleb128 0x3
	.uleb128 0x8
	.uleb128 0x3a
	.uleb128 0xb
	.uleb128 0x3b
	.uleb128 0xb
	.uleb128 0x39
	.uleb128 0xb
	.uleb128 0x27
	.uleb128 0x19
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x3c
	.uleb128 0x19
	.uleb128 0x1
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x13
	.uleb128 0x37
	.byte	0
	.uleb128 0x49
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x14
	.uleb128 0xb
	.byte	0x1
	.uleb128 0x31
	.uleb128 0x13
	.uleb128 0x55
	.uleb128 0x17
	.byte	0
	.byte	0
	.uleb128 0x15
	.uleb128 0x5
	.byte	0
	.uleb128 0x31
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x16
	.uleb128 0x26
	.byte	0
	.uleb128 0x49
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x17
	.uleb128 0x16
	.byte	0
	.uleb128 0x3
	.uleb128 0x8
	.uleb128 0x3a
	.uleb128 0xb
	.uleb128 0x3b
	.uleb128 0xb
	.uleb128 0x39
	.uleb128 0xb
	.uleb128 0x49
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x18
	.uleb128 0x34
	.byte	0
	.uleb128 0x3
	.uleb128 0x8
	.uleb128 0x3a
	.uleb128 0x21
	.sleb128 1
	.uleb128 0x3b
	.uleb128 0xb
	.uleb128 0x39
	.uleb128 0xb
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x2
	.uleb128 0x18
	.byte	0
	.byte	0
	.uleb128 0x19
	.uleb128 0x2e
	.byte	0x1
	.uleb128 0x3
	.uleb128 0x8
	.uleb128 0x3a
	.uleb128 0x21
	.sleb128 1
	.uleb128 0x3b
	.uleb128 0xb
	.uleb128 0x39
	.uleb128 0xb
	.uleb128 0x27
	.uleb128 0x19
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x11
	.uleb128 0x1
	.uleb128 0x12
	.uleb128 0x7
	.uleb128 0x40
	.uleb128 0x18
	.uleb128 0x7a
	.uleb128 0x19
	.uleb128 0x1
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x1a
	.uleb128 0x2e
	.byte	0x1
	.uleb128 0x3
	.uleb128 0x8
	.uleb128 0x3a
	.uleb128 0x21
	.sleb128 1
	.uleb128 0x3b
	.uleb128 0xb
	.uleb128 0x39
	.uleb128 0x21
	.sleb128 13
	.uleb128 0x27
	.uleb128 0x19
	.uleb128 0x11
	.uleb128 0x1
	.uleb128 0x12
	.uleb128 0x7
	.uleb128 0x40
	.uleb128 0x18
	.uleb128 0x7a
	.uleb128 0x19
	.uleb128 0x1
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x1b
	.uleb128 0x2e
	.byte	0x1
	.uleb128 0x3
	.uleb128 0x8
	.uleb128 0x3a
	.uleb128 0x21
	.sleb128 1
	.uleb128 0x3b
	.uleb128 0xb
	.uleb128 0x39
	.uleb128 0x21
	.sleb128 13
	.uleb128 0x27
	.uleb128 0x19
	.uleb128 0x20
	.uleb128 0x21
	.sleb128 1
	.uleb128 0x1
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x1c
	.uleb128 0x13
	.byte	0x1
	.uleb128 0x3
	.uleb128 0x8
	.uleb128 0xb
	.uleb128 0xb
	.uleb128 0x3a
	.uleb128 0xb
	.uleb128 0x3b
	.uleb128 0xb
	.uleb128 0x39
	.uleb128 0xb
	.uleb128 0x1
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x1d
	.uleb128 0x34
	.byte	0
	.uleb128 0x3
	.uleb128 0x8
	.uleb128 0x3a
	.uleb128 0x21
	.sleb128 1
	.uleb128 0x3b
	.uleb128 0x5
	.uleb128 0x39
	.uleb128 0xb
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x2
	.uleb128 0x17
	.uleb128 0x2137
	.uleb128 0x17
	.byte	0
	.byte	0
	.uleb128 0x1e
	.uleb128 0x1d
	.byte	0x1
	.uleb128 0x31
	.uleb128 0x13
	.uleb128 0x55
	.uleb128 0x17
	.uleb128 0x58
	.uleb128 0x21
	.sleb128 1
	.uleb128 0x59
	.uleb128 0xb
	.uleb128 0x57
	.uleb128 0x21
	.sleb128 5
	.uleb128 0x1
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x1f
	.uleb128 0x2e
	.byte	0x1
	.uleb128 0x3
	.uleb128 0x8
	.uleb128 0x3a
	.uleb128 0x21
	.sleb128 1
	.uleb128 0x3b
	.uleb128 0xb
	.uleb128 0x39
	.uleb128 0xb
	.uleb128 0x27
	.uleb128 0x19
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x20
	.uleb128 0x21
	.sleb128 1
	.uleb128 0x1
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x20
	.uleb128 0x11
	.byte	0x1
	.uleb128 0x25
	.uleb128 0x8
	.uleb128 0x13
	.uleb128 0xb
	.uleb128 0x90
	.uleb128 0xb
	.uleb128 0x91
	.uleb128 0x6
	.uleb128 0x3
	.uleb128 0x1f
	.uleb128 0x1b
	.uleb128 0x1f
	.uleb128 0x55
	.uleb128 0x17
	.uleb128 0x11
	.uleb128 0x1
	.uleb128 0x10
	.uleb128 0x17
	.byte	0
	.byte	0
	.uleb128 0x21
	.uleb128 0x1
	.byte	0x1
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x1
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x22
	.uleb128 0x21
	.byte	0
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x2f
	.uleb128 0xb
	.byte	0
	.byte	0
	.uleb128 0x23
	.uleb128 0xf
	.byte	0
	.uleb128 0xb
	.uleb128 0xb
	.byte	0
	.byte	0
	.uleb128 0x24
	.uleb128 0x2e
	.byte	0
	.uleb128 0x3f
	.uleb128 0x19
	.uleb128 0x3
	.uleb128 0x8
	.uleb128 0x3a
	.uleb128 0xb
	.uleb128 0x3b
	.uleb128 0xb
	.uleb128 0x39
	.uleb128 0xb
	.uleb128 0x27
	.uleb128 0x19
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x3c
	.uleb128 0x19
	.byte	0
	.byte	0
	.uleb128 0x25
	.uleb128 0x2e
	.byte	0x1
	.uleb128 0x3f
	.uleb128 0x19
	.uleb128 0x3
	.uleb128 0x8
	.uleb128 0x3a
	.uleb128 0xb
	.uleb128 0x3b
	.uleb128 0x5
	.uleb128 0x39
	.uleb128 0xb
	.uleb128 0x27
	.uleb128 0x19
	.uleb128 0x3c
	.uleb128 0x19
	.uleb128 0x1
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x26
	.uleb128 0x2e
	.byte	0x1
	.uleb128 0x3f
	.uleb128 0x19
	.uleb128 0x3
	.uleb128 0x8
	.uleb128 0x3a
	.uleb128 0xb
	.uleb128 0x3b
	.uleb128 0x5
	.uleb128 0x39
	.uleb128 0xb
	.uleb128 0x6e
	.uleb128 0x8
	.uleb128 0x27
	.uleb128 0x19
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x3c
	.uleb128 0x19
	.uleb128 0x1
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x27
	.uleb128 0x18
	.byte	0
	.byte	0
	.byte	0
	.uleb128 0x28
	.uleb128 0x2e
	.byte	0x1
	.uleb128 0x3f
	.uleb128 0x19
	.uleb128 0x3
	.uleb128 0x8
	.uleb128 0x3a
	.uleb128 0xb
	.uleb128 0x3b
	.uleb128 0xb
	.uleb128 0x39
	.uleb128 0xb
	.uleb128 0x27
	.uleb128 0x19
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x11
	.uleb128 0x1
	.uleb128 0x12
	.uleb128 0x7
	.uleb128 0x40
	.uleb128 0x18
	.uleb128 0x7a
	.uleb128 0x19
	.uleb128 0x1
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x29
	.uleb128 0x34
	.byte	0
	.uleb128 0x3
	.uleb128 0xe
	.uleb128 0x3a
	.uleb128 0xb
	.uleb128 0x3b
	.uleb128 0xb
	.uleb128 0x39
	.uleb128 0xb
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x2
	.uleb128 0x17
	.uleb128 0x2137
	.uleb128 0x17
	.byte	0
	.byte	0
	.uleb128 0x2a
	.uleb128 0x34
	.byte	0
	.uleb128 0x3
	.uleb128 0x8
	.uleb128 0x3a
	.uleb128 0xb
	.uleb128 0x3b
	.uleb128 0x5
	.uleb128 0x39
	.uleb128 0xb
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x2
	.uleb128 0x18
	.byte	0
	.byte	0
	.uleb128 0x2b
	.uleb128 0xb
	.byte	0x1
	.uleb128 0x55
	.uleb128 0x17
	.uleb128 0x1
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x2c
	.uleb128 0x1d
	.byte	0x1
	.uleb128 0x31
	.uleb128 0x13
	.uleb128 0x52
	.uleb128 0x1
	.uleb128 0x2138
	.uleb128 0xb
	.uleb128 0x55
	.uleb128 0x17
	.uleb128 0x58
	.uleb128 0xb
	.uleb128 0x59
	.uleb128 0x5
	.uleb128 0x57
	.uleb128 0xb
	.uleb128 0x1
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x2d
	.uleb128 0xb
	.byte	0x1
	.uleb128 0x31
	.uleb128 0x13
	.uleb128 0x11
	.uleb128 0x1
	.uleb128 0x12
	.uleb128 0x7
	.uleb128 0x1
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x2e
	.uleb128 0x1d
	.byte	0x1
	.uleb128 0x31
	.uleb128 0x13
	.uleb128 0x52
	.uleb128 0x1
	.uleb128 0x2138
	.uleb128 0xb
	.uleb128 0x55
	.uleb128 0x17
	.uleb128 0x58
	.uleb128 0xb
	.uleb128 0x59
	.uleb128 0xb
	.uleb128 0x57
	.uleb128 0xb
	.uleb128 0x1
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x2f
	.uleb128 0x34
	.byte	0
	.uleb128 0x31
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x30
	.uleb128 0x1d
	.byte	0x1
	.uleb128 0x31
	.uleb128 0x13
	.uleb128 0x52
	.uleb128 0x1
	.uleb128 0x2138
	.uleb128 0xb
	.uleb128 0x55
	.uleb128 0x17
	.uleb128 0x58
	.uleb128 0xb
	.uleb128 0x59
	.uleb128 0xb
	.uleb128 0x57
	.uleb128 0xb
	.byte	0
	.byte	0
	.uleb128 0x31
	.uleb128 0x5
	.byte	0
	.uleb128 0x3
	.uleb128 0xe
	.uleb128 0x3a
	.uleb128 0xb
	.uleb128 0x3b
	.uleb128 0xb
	.uleb128 0x39
	.uleb128 0xb
	.uleb128 0x49
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x32
	.uleb128 0x48
	.byte	0x1
	.uleb128 0x7d
	.uleb128 0x1
	.uleb128 0x82
	.uleb128 0x19
	.uleb128 0x7f
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x33
	.uleb128 0x2e
	.byte	0
	.uleb128 0x3f
	.uleb128 0x19
	.uleb128 0x3c
	.uleb128 0x19
	.uleb128 0x6e
	.uleb128 0x8
	.uleb128 0x3
	.uleb128 0x8
	.byte	0
	.byte	0
	.uleb128 0x34
	.uleb128 0x2e
	.byte	0
	.uleb128 0x3f
	.uleb128 0x19
	.uleb128 0x3c
	.uleb128 0x19
	.uleb128 0x6e
	.uleb128 0x8
	.uleb128 0x3
	.uleb128 0x8
	.uleb128 0x3a
	.uleb128 0xb
	.uleb128 0x3b
	.uleb128 0xb
	.byte	0
	.byte	0
	.byte	0
	.section	.debug_loclists,"dr"
	.long	.Ldebug_loc3-.Ldebug_loc2
.Ldebug_loc2:
	.word	0x5
	.byte	0x8
	.byte	0
	.long	0
.Ldebug_loc0:
.LVUS48:
	.uleb128 0
	.uleb128 .LVU329
	.uleb128 .LVU329
	.uleb128 .LVU361
	.uleb128 .LVU361
	.uleb128 .LVU368
	.uleb128 .LVU368
	.uleb128 .LVU383
	.uleb128 .LVU383
	.uleb128 .LVU535
	.uleb128 .LVU535
	.uleb128 .LVU547
	.uleb128 .LVU547
	.uleb128 .LVU559
	.uleb128 .LVU559
	.uleb128 .LVU563
	.uleb128 .LVU563
	.uleb128 0
.LLST48:
	.byte	0x6
	.quad	.LVL76
	.byte	0x4
	.uleb128 .LVL76-.LVL76
	.uleb128 .LVL77-1-.LVL76
	.uleb128 0x1
	.byte	0x52
	.byte	0x4
	.uleb128 .LVL77-1-.LVL76
	.uleb128 .LVL90-.LVL76
	.uleb128 0x1
	.byte	0x5d
	.byte	0x4
	.uleb128 .LVL90-.LVL76
	.uleb128 .LVL94-.LVL76
	.uleb128 0x4
	.byte	0xa3
	.uleb128 0x1
	.byte	0x52
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL94-.LVL76
	.uleb128 .LVL99-.LVL76
	.uleb128 0x1
	.byte	0x5d
	.byte	0x4
	.uleb128 .LVL99-.LVL76
	.uleb128 .LVL148-.LVL76
	.uleb128 0x4
	.byte	0xa3
	.uleb128 0x1
	.byte	0x52
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL148-.LVL76
	.uleb128 .LVL154-.LVL76
	.uleb128 0x1
	.byte	0x5d
	.byte	0x4
	.uleb128 .LVL154-.LVL76
	.uleb128 .LVL163-.LVL76
	.uleb128 0x4
	.byte	0xa3
	.uleb128 0x1
	.byte	0x52
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL163-.LVL76
	.uleb128 .LVL164-.LVL76
	.uleb128 0x1
	.byte	0x5d
	.byte	0x4
	.uleb128 .LVL164-.LVL76
	.uleb128 .LFE35-.LVL76
	.uleb128 0x4
	.byte	0xa3
	.uleb128 0x1
	.byte	0x52
	.byte	0x9f
	.byte	0
.LVUS49:
	.uleb128 0
	.uleb128 .LVU329
	.uleb128 .LVU329
	.uleb128 .LVU367
	.uleb128 .LVU367
	.uleb128 .LVU368
	.uleb128 .LVU368
	.uleb128 .LVU398
	.uleb128 .LVU398
	.uleb128 .LVU535
	.uleb128 .LVU535
	.uleb128 .LVU547
	.uleb128 .LVU547
	.uleb128 .LVU559
	.uleb128 .LVU559
	.uleb128 .LVU564
	.uleb128 .LVU564
	.uleb128 0
.LLST49:
	.byte	0x6
	.quad	.LVL76
	.byte	0x4
	.uleb128 .LVL76-.LVL76
	.uleb128 .LVL77-1-.LVL76
	.uleb128 0x1
	.byte	0x51
	.byte	0x4
	.uleb128 .LVL77-1-.LVL76
	.uleb128 .LVL93-.LVL76
	.uleb128 0x1
	.byte	0x5c
	.byte	0x4
	.uleb128 .LVL93-.LVL76
	.uleb128 .LVL94-.LVL76
	.uleb128 0x4
	.byte	0xa3
	.uleb128 0x1
	.byte	0x51
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL94-.LVL76
	.uleb128 .LVL104-.LVL76
	.uleb128 0x1
	.byte	0x5c
	.byte	0x4
	.uleb128 .LVL104-.LVL76
	.uleb128 .LVL148-.LVL76
	.uleb128 0x4
	.byte	0xa3
	.uleb128 0x1
	.byte	0x51
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL148-.LVL76
	.uleb128 .LVL154-.LVL76
	.uleb128 0x1
	.byte	0x5c
	.byte	0x4
	.uleb128 .LVL154-.LVL76
	.uleb128 .LVL163-.LVL76
	.uleb128 0x4
	.byte	0xa3
	.uleb128 0x1
	.byte	0x51
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL163-.LVL76
	.uleb128 .LVL165-.LVL76
	.uleb128 0x1
	.byte	0x5c
	.byte	0x4
	.uleb128 .LVL165-.LVL76
	.uleb128 .LFE35-.LVL76
	.uleb128 0x4
	.byte	0xa3
	.uleb128 0x1
	.byte	0x51
	.byte	0x9f
	.byte	0
.LVUS50:
	.uleb128 .LVU334
	.uleb128 .LVU340
	.uleb128 .LVU378
	.uleb128 .LVU379
	.uleb128 .LVU559
	.uleb128 .LVU564
.LLST50:
	.byte	0x6
	.quad	.LVL78
	.byte	0x4
	.uleb128 .LVL78-.LVL78
	.uleb128 .LVL79-.LVL78
	.uleb128 0x2
	.byte	0x30
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL98-.LVL78
	.uleb128 .LVL98-.LVL78
	.uleb128 0x1
	.byte	0x55
	.byte	0x4
	.uleb128 .LVL163-.LVL78
	.uleb128 .LVL165-.LVL78
	.uleb128 0x2
	.byte	0x30
	.byte	0x9f
	.byte	0
.LVUS51:
	.uleb128 .LVU387
	.uleb128 .LVU535
	.uleb128 .LVU544
	.uleb128 .LVU547
	.uleb128 .LVU547
	.uleb128 .LVU559
	.uleb128 .LVU564
	.uleb128 0
.LLST51:
	.byte	0x6
	.quad	.LVL100
	.byte	0x4
	.uleb128 .LVL100-.LVL100
	.uleb128 .LVL148-.LVL100
	.uleb128 0x2
	.byte	0x30
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL153-.LVL100
	.uleb128 .LVL154-.LVL100
	.uleb128 0x2
	.byte	0x31
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL154-.LVL100
	.uleb128 .LVL163-.LVL100
	.uleb128 0x2
	.byte	0x30
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL165-.LVL100
	.uleb128 .LFE35-.LVL100
	.uleb128 0x2
	.byte	0x30
	.byte	0x9f
	.byte	0
.LVUS52:
	.uleb128 .LVU393
	.uleb128 .LVU397
	.uleb128 .LVU397
	.uleb128 .LVU400
	.uleb128 .LVU400
	.uleb128 .LVU439
	.uleb128 .LVU439
	.uleb128 .LVU535
	.uleb128 .LVU547
	.uleb128 .LVU559
	.uleb128 .LVU564
	.uleb128 0
.LLST52:
	.byte	0x6
	.quad	.LVL101
	.byte	0x4
	.uleb128 .LVL101-.LVL101
	.uleb128 .LVL103-.LVL101
	.uleb128 0x1
	.byte	0x54
	.byte	0x4
	.uleb128 .LVL103-.LVL101
	.uleb128 .LVL105-1-.LVL101
	.uleb128 0x1
	.byte	0x52
	.byte	0x4
	.uleb128 .LVL105-1-.LVL101
	.uleb128 .LVL115-.LVL101
	.uleb128 0x5
	.byte	0x73
	.sleb128 0
	.byte	0x12
	.byte	0x1e
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL115-.LVL101
	.uleb128 .LVL148-.LVL101
	.uleb128 0xb
	.byte	0x7d
	.sleb128 0
	.byte	0xc
	.long	0xffffffff
	.byte	0x1a
	.byte	0x12
	.byte	0x1e
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL154-.LVL101
	.uleb128 .LVL163-.LVL101
	.uleb128 0xb
	.byte	0x7d
	.sleb128 0
	.byte	0xc
	.long	0xffffffff
	.byte	0x1a
	.byte	0x12
	.byte	0x1e
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL165-.LVL101
	.uleb128 .LFE35-.LVL101
	.uleb128 0x5
	.byte	0x73
	.sleb128 0
	.byte	0x12
	.byte	0x1e
	.byte	0x9f
	.byte	0
.LVUS53:
	.uleb128 .LVU398
	.uleb128 .LVU400
	.uleb128 .LVU400
	.uleb128 .LVU443
	.uleb128 .LVU443
	.uleb128 .LVU486
	.uleb128 .LVU486
	.uleb128 .LVU487
	.uleb128 .LVU487
	.uleb128 .LVU491
	.uleb128 .LVU491
	.uleb128 .LVU494
	.uleb128 .LVU494
	.uleb128 .LVU535
	.uleb128 .LVU547
	.uleb128 .LVU554
	.uleb128 .LVU564
	.uleb128 0
.LLST53:
	.byte	0x6
	.quad	.LVL104
	.byte	0x4
	.uleb128 .LVL104-.LVL104
	.uleb128 .LVL105-1-.LVL104
	.uleb128 0x1
	.byte	0x50
	.byte	0x4
	.uleb128 .LVL105-1-.LVL104
	.uleb128 .LVL117-.LVL104
	.uleb128 0x1
	.byte	0x5c
	.byte	0x4
	.uleb128 .LVL117-.LVL104
	.uleb128 .LVL129-.LVL104
	.uleb128 0x3
	.byte	0x91
	.sleb128 -264
	.byte	0x4
	.uleb128 .LVL129-.LVL104
	.uleb128 .LVL130-.LVL104
	.uleb128 0x1
	.byte	0x5c
	.byte	0x4
	.uleb128 .LVL130-.LVL104
	.uleb128 .LVL133-.LVL104
	.uleb128 0x1
	.byte	0x56
	.byte	0x4
	.uleb128 .LVL133-.LVL104
	.uleb128 .LVL134-.LVL104
	.uleb128 0x1
	.byte	0x5c
	.byte	0x4
	.uleb128 .LVL134-.LVL104
	.uleb128 .LVL148-.LVL104
	.uleb128 0x1
	.byte	0x56
	.byte	0x4
	.uleb128 .LVL154-.LVL104
	.uleb128 .LVL159-.LVL104
	.uleb128 0x3
	.byte	0x91
	.sleb128 -264
	.byte	0x4
	.uleb128 .LVL165-.LVL104
	.uleb128 .LFE35-.LVL104
	.uleb128 0x1
	.byte	0x5c
	.byte	0
.LVUS54:
	.uleb128 .LVU402
	.uleb128 .LVU404
	.uleb128 .LVU404
	.uleb128 .LVU487
	.uleb128 .LVU487
	.uleb128 .LVU490
	.uleb128 .LVU490
	.uleb128 .LVU491
	.uleb128 .LVU491
	.uleb128 .LVU495
	.uleb128 .LVU495
	.uleb128 .LVU535
	.uleb128 .LVU547
	.uleb128 .LVU559
	.uleb128 .LVU564
	.uleb128 0
.LLST54:
	.byte	0x6
	.quad	.LVL106
	.byte	0x4
	.uleb128 .LVL106-.LVL106
	.uleb128 .LVL107-1-.LVL106
	.uleb128 0x1
	.byte	0x50
	.byte	0x4
	.uleb128 .LVL107-1-.LVL106
	.uleb128 .LVL130-.LVL106
	.uleb128 0x1
	.byte	0x56
	.byte	0x4
	.uleb128 .LVL130-.LVL106
	.uleb128 .LVL132-.LVL106
	.uleb128 0x1
	.byte	0x5c
	.byte	0x4
	.uleb128 .LVL132-.LVL106
	.uleb128 .LVL133-.LVL106
	.uleb128 0x1
	.byte	0x50
	.byte	0x4
	.uleb128 .LVL133-.LVL106
	.uleb128 .LVL134-.LVL106
	.uleb128 0x1
	.byte	0x56
	.byte	0x4
	.uleb128 .LVL134-.LVL106
	.uleb128 .LVL148-.LVL106
	.uleb128 0x1
	.byte	0x5c
	.byte	0x4
	.uleb128 .LVL154-.LVL106
	.uleb128 .LVL163-.LVL106
	.uleb128 0x1
	.byte	0x56
	.byte	0x4
	.uleb128 .LVL165-.LVL106
	.uleb128 .LFE35-.LVL106
	.uleb128 0x1
	.byte	0x56
	.byte	0
.LVUS55:
	.uleb128 .LVU406
	.uleb128 .LVU408
	.uleb128 .LVU408
	.uleb128 .LVU535
	.uleb128 .LVU547
	.uleb128 .LVU559
	.uleb128 .LVU564
	.uleb128 0
.LLST55:
	.byte	0x6
	.quad	.LVL108
	.byte	0x4
	.uleb128 .LVL108-.LVL108
	.uleb128 .LVL109-.LVL108
	.uleb128 0x1
	.byte	0x50
	.byte	0x4
	.uleb128 .LVL109-.LVL108
	.uleb128 .LVL148-.LVL108
	.uleb128 0x1
	.byte	0x5f
	.byte	0x4
	.uleb128 .LVL154-.LVL108
	.uleb128 .LVL163-.LVL108
	.uleb128 0x1
	.byte	0x5f
	.byte	0x4
	.uleb128 .LVL165-.LVL108
	.uleb128 .LFE35-.LVL108
	.uleb128 0x1
	.byte	0x5f
	.byte	0
.LVUS56:
	.uleb128 .LVU472
	.uleb128 .LVU476
	.uleb128 .LVU476
	.uleb128 .LVU477
	.uleb128 .LVU477
	.uleb128 .LVU482
	.uleb128 .LVU482
	.uleb128 .LVU535
	.uleb128 .LVU547
	.uleb128 .LVU549
	.uleb128 .LVU549
	.uleb128 .LVU552
.LLST56:
	.byte	0x6
	.quad	.LVL125
	.byte	0x4
	.uleb128 .LVL125-.LVL125
	.uleb128 .LVL126-1-.LVL125
	.uleb128 0x1
	.byte	0x50
	.byte	0x4
	.uleb128 .LVL126-1-.LVL125
	.uleb128 .LVL127-.LVL125
	.uleb128 0x1
	.byte	0x53
	.byte	0x4
	.uleb128 .LVL127-.LVL125
	.uleb128 .LVL128-1-.LVL125
	.uleb128 0x1
	.byte	0x50
	.byte	0x4
	.uleb128 .LVL128-1-.LVL125
	.uleb128 .LVL148-.LVL125
	.uleb128 0x1
	.byte	0x53
	.byte	0x4
	.uleb128 .LVL154-.LVL125
	.uleb128 .LVL155-1-.LVL125
	.uleb128 0x1
	.byte	0x50
	.byte	0x4
	.uleb128 .LVL155-1-.LVL125
	.uleb128 .LVL157-.LVL125
	.uleb128 0x1
	.byte	0x53
	.byte	0
.LVUS76:
	.uleb128 .LVU486
	.uleb128 .LVU487
	.uleb128 .LVU487
	.uleb128 .LVU521
	.uleb128 .LVU521
	.uleb128 .LVU524
	.uleb128 .LVU524
	.uleb128 .LVU535
.LLST76:
	.byte	0x6
	.quad	.LVL129
	.byte	0x4
	.uleb128 .LVL129-.LVL129
	.uleb128 .LVL130-.LVL129
	.uleb128 0x2
	.byte	0x31
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL130-.LVL129
	.uleb128 .LVL141-.LVL129
	.uleb128 0x1
	.byte	0x55
	.byte	0x4
	.uleb128 .LVL141-.LVL129
	.uleb128 .LVL142-.LVL129
	.uleb128 0x3
	.byte	0x75
	.sleb128 -1
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL142-.LVL129
	.uleb128 .LVL148-.LVL129
	.uleb128 0x1
	.byte	0x55
	.byte	0
.LVUS78:
	.uleb128 .LVU487
	.uleb128 .LVU490
	.uleb128 .LVU490
	.uleb128 .LVU491
	.uleb128 .LVU493
	.uleb128 .LVU535
.LLST78:
	.byte	0x6
	.quad	.LVL130
	.byte	0x4
	.uleb128 .LVL130-.LVL130
	.uleb128 .LVL132-.LVL130
	.uleb128 0x1
	.byte	0x5c
	.byte	0x4
	.uleb128 .LVL132-.LVL130
	.uleb128 .LVL133-.LVL130
	.uleb128 0x1
	.byte	0x50
	.byte	0x4
	.uleb128 .LVL134-.LVL130
	.uleb128 .LVL148-.LVL130
	.uleb128 0x1
	.byte	0x5c
	.byte	0
.LVUS80:
	.uleb128 .LVU509
	.uleb128 .LVU522
.LLST80:
	.byte	0x8
	.quad	.LVL137
	.uleb128 .LVL142-.LVL137
	.uleb128 0x1
	.byte	0x53
	.byte	0
.LVUS81:
	.uleb128 .LVU509
	.uleb128 .LVU521
	.uleb128 .LVU521
	.uleb128 .LVU522
.LLST81:
	.byte	0x6
	.quad	.LVL137
	.byte	0x4
	.uleb128 .LVL137-.LVL137
	.uleb128 .LVL141-.LVL137
	.uleb128 0x1
	.byte	0x55
	.byte	0x4
	.uleb128 .LVL141-.LVL137
	.uleb128 .LVL142-.LVL137
	.uleb128 0x3
	.byte	0x75
	.sleb128 -1
	.byte	0x9f
	.byte	0
.LVUS82:
	.uleb128 .LVU509
	.uleb128 .LVU522
.LLST82:
	.byte	0x8
	.quad	.LVL137
	.uleb128 .LVL142-.LVL137
	.uleb128 0x4
	.byte	0x91
	.sleb128 -224
	.byte	0x9f
	.byte	0
.LVUS83:
	.uleb128 .LVU513
	.uleb128 .LVU514
	.uleb128 .LVU514
	.uleb128 .LVU516
	.uleb128 .LVU516
	.uleb128 .LVU518
.LLST83:
	.byte	0x6
	.quad	.LVL138
	.byte	0x4
	.uleb128 .LVL138-.LVL138
	.uleb128 .LVL138-.LVL138
	.uleb128 0x2
	.byte	0x30
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL138-.LVL138
	.uleb128 .LVL139-.LVL138
	.uleb128 0xb
	.byte	0x7e
	.sleb128 0
	.byte	0x91
	.sleb128 0
	.byte	0x1c
	.byte	0x23
	.uleb128 0xd4
	.byte	0x32
	.byte	0x25
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL139-.LVL138
	.uleb128 .LVL140-.LVL138
	.uleb128 0xb
	.byte	0x7e
	.sleb128 0
	.byte	0x91
	.sleb128 0
	.byte	0x1c
	.byte	0x23
	.uleb128 0xd0
	.byte	0x32
	.byte	0x25
	.byte	0x9f
	.byte	0
.LVUS58:
	.uleb128 .LVU335
	.uleb128 .LVU361
	.uleb128 .LVU368
	.uleb128 .LVU383
	.uleb128 .LVU383
	.uleb128 .LVU387
	.uleb128 .LVU535
	.uleb128 .LVU544
	.uleb128 .LVU559
	.uleb128 .LVU563
	.uleb128 .LVU563
	.uleb128 .LVU564
.LLST58:
	.byte	0x6
	.quad	.LVL78
	.byte	0x4
	.uleb128 .LVL78-.LVL78
	.uleb128 .LVL90-.LVL78
	.uleb128 0x1
	.byte	0x5d
	.byte	0x4
	.uleb128 .LVL94-.LVL78
	.uleb128 .LVL99-.LVL78
	.uleb128 0x1
	.byte	0x5d
	.byte	0x4
	.uleb128 .LVL99-.LVL78
	.uleb128 .LVL100-.LVL78
	.uleb128 0x4
	.byte	0xa3
	.uleb128 0x1
	.byte	0x52
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL148-.LVL78
	.uleb128 .LVL153-.LVL78
	.uleb128 0x1
	.byte	0x5d
	.byte	0x4
	.uleb128 .LVL163-.LVL78
	.uleb128 .LVL164-.LVL78
	.uleb128 0x1
	.byte	0x5d
	.byte	0x4
	.uleb128 .LVL164-.LVL78
	.uleb128 .LVL165-.LVL78
	.uleb128 0x4
	.byte	0xa3
	.uleb128 0x1
	.byte	0x52
	.byte	0x9f
	.byte	0
.LVUS59:
	.uleb128 .LVU335
	.uleb128 .LVU361
	.uleb128 .LVU368
	.uleb128 .LVU387
	.uleb128 .LVU535
	.uleb128 .LVU544
	.uleb128 .LVU559
	.uleb128 .LVU564
.LLST59:
	.byte	0x6
	.quad	.LVL78
	.byte	0x4
	.uleb128 .LVL78-.LVL78
	.uleb128 .LVL90-.LVL78
	.uleb128 0x1
	.byte	0x5c
	.byte	0x4
	.uleb128 .LVL94-.LVL78
	.uleb128 .LVL100-.LVL78
	.uleb128 0x1
	.byte	0x5c
	.byte	0x4
	.uleb128 .LVL148-.LVL78
	.uleb128 .LVL153-.LVL78
	.uleb128 0x1
	.byte	0x5c
	.byte	0x4
	.uleb128 .LVL163-.LVL78
	.uleb128 .LVL165-.LVL78
	.uleb128 0x1
	.byte	0x5c
	.byte	0
.LVUS60:
	.uleb128 .LVU335
	.uleb128 .LVU344
	.uleb128 .LVU344
	.uleb128 .LVU345
	.uleb128 .LVU345
	.uleb128 .LVU361
	.uleb128 .LVU368
	.uleb128 .LVU387
	.uleb128 .LVU535
	.uleb128 .LVU544
	.uleb128 .LVU559
	.uleb128 .LVU564
.LLST60:
	.byte	0x6
	.quad	.LVL78
	.byte	0x4
	.uleb128 .LVL78-.LVL78
	.uleb128 .LVL80-.LVL78
	.uleb128 0x4
	.byte	0x91
	.sleb128 -232
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL80-.LVL78
	.uleb128 .LVL81-1-.LVL78
	.uleb128 0x1
	.byte	0x51
	.byte	0x4
	.uleb128 .LVL81-1-.LVL78
	.uleb128 .LVL90-.LVL78
	.uleb128 0x4
	.byte	0x91
	.sleb128 -232
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL94-.LVL78
	.uleb128 .LVL100-.LVL78
	.uleb128 0x4
	.byte	0x91
	.sleb128 -232
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL148-.LVL78
	.uleb128 .LVL153-.LVL78
	.uleb128 0x4
	.byte	0x91
	.sleb128 -232
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL163-.LVL78
	.uleb128 .LVL165-.LVL78
	.uleb128 0x4
	.byte	0x91
	.sleb128 -232
	.byte	0x9f
	.byte	0
.LVUS61:
	.uleb128 .LVU335
	.uleb128 .LVU359
	.uleb128 .LVU359
	.uleb128 .LVU360
	.uleb128 .LVU360
	.uleb128 .LVU361
	.uleb128 .LVU368
	.uleb128 .LVU387
	.uleb128 .LVU535
	.uleb128 .LVU544
	.uleb128 .LVU559
	.uleb128 .LVU564
.LLST61:
	.byte	0x6
	.quad	.LVL78
	.byte	0x4
	.uleb128 .LVL78-.LVL78
	.uleb128 .LVL88-.LVL78
	.uleb128 0x4
	.byte	0x91
	.sleb128 -228
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL88-.LVL78
	.uleb128 .LVL89-1-.LVL78
	.uleb128 0x1
	.byte	0x51
	.byte	0x4
	.uleb128 .LVL89-1-.LVL78
	.uleb128 .LVL90-.LVL78
	.uleb128 0x4
	.byte	0x91
	.sleb128 -228
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL94-.LVL78
	.uleb128 .LVL100-.LVL78
	.uleb128 0x4
	.byte	0x91
	.sleb128 -228
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL148-.LVL78
	.uleb128 .LVL153-.LVL78
	.uleb128 0x4
	.byte	0x91
	.sleb128 -228
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL163-.LVL78
	.uleb128 .LVL165-.LVL78
	.uleb128 0x4
	.byte	0x91
	.sleb128 -228
	.byte	0x9f
	.byte	0
.LVUS62:
	.uleb128 .LVU335
	.uleb128 .LVU361
	.uleb128 .LVU368
	.uleb128 .LVU387
	.uleb128 .LVU535
	.uleb128 .LVU544
	.uleb128 .LVU559
	.uleb128 .LVU564
.LLST62:
	.byte	0x6
	.quad	.LVL78
	.byte	0x4
	.uleb128 .LVL78-.LVL78
	.uleb128 .LVL90-.LVL78
	.uleb128 0x6
	.byte	0xa0
	.secrel32	.Ldebug_info0+1124
	.sleb128 0
	.byte	0x4
	.uleb128 .LVL94-.LVL78
	.uleb128 .LVL100-.LVL78
	.uleb128 0x6
	.byte	0xa0
	.secrel32	.Ldebug_info0+1124
	.sleb128 0
	.byte	0x4
	.uleb128 .LVL148-.LVL78
	.uleb128 .LVL153-.LVL78
	.uleb128 0x6
	.byte	0xa0
	.secrel32	.Ldebug_info0+1124
	.sleb128 0
	.byte	0x4
	.uleb128 .LVL163-.LVL78
	.uleb128 .LVL165-.LVL78
	.uleb128 0x6
	.byte	0xa0
	.secrel32	.Ldebug_info0+1124
	.sleb128 0
	.byte	0
.LVUS64:
	.uleb128 .LVU338
	.uleb128 .LVU340
	.uleb128 .LVU340
	.uleb128 .LVU341
	.uleb128 .LVU341
	.uleb128 .LVU347
	.uleb128 .LVU347
	.uleb128 .LVU348
	.uleb128 .LVU348
	.uleb128 .LVU356
	.uleb128 .LVU356
	.uleb128 .LVU361
	.uleb128 .LVU368
	.uleb128 .LVU372
	.uleb128 .LVU372
	.uleb128 .LVU376
	.uleb128 .LVU376
	.uleb128 .LVU379
	.uleb128 .LVU535
	.uleb128 .LVU541
	.uleb128 .LVU559
	.uleb128 .LVU564
.LLST64:
	.byte	0x6
	.quad	.LVL78
	.byte	0x4
	.uleb128 .LVL78-.LVL78
	.uleb128 .LVL79-.LVL78
	.uleb128 0x2
	.byte	0x31
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL79-.LVL78
	.uleb128 .LVL79-.LVL78
	.uleb128 0x3
	.byte	0x73
	.sleb128 -1
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL79-.LVL78
	.uleb128 .LVL82-.LVL78
	.uleb128 0x1
	.byte	0x53
	.byte	0x4
	.uleb128 .LVL82-.LVL78
	.uleb128 .LVL83-.LVL78
	.uleb128 0x3
	.byte	0x73
	.sleb128 1
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL83-.LVL78
	.uleb128 .LVL87-.LVL78
	.uleb128 0x3
	.byte	0x73
	.sleb128 -1
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL87-.LVL78
	.uleb128 .LVL90-.LVL78
	.uleb128 0x1
	.byte	0x53
	.byte	0x4
	.uleb128 .LVL94-.LVL78
	.uleb128 .LVL96-.LVL78
	.uleb128 0x3
	.byte	0x73
	.sleb128 -1
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL96-.LVL78
	.uleb128 .LVL97-.LVL78
	.uleb128 0x1
	.byte	0x53
	.byte	0x4
	.uleb128 .LVL97-.LVL78
	.uleb128 .LVL98-.LVL78
	.uleb128 0x3
	.byte	0x73
	.sleb128 -2
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL148-.LVL78
	.uleb128 .LVL151-.LVL78
	.uleb128 0x3
	.byte	0x73
	.sleb128 -1
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL163-.LVL78
	.uleb128 .LVL165-.LVL78
	.uleb128 0x2
	.byte	0x31
	.byte	0x9f
	.byte	0
.LVUS66:
	.uleb128 .LVU413
	.uleb128 .LVU421
	.uleb128 .LVU428
	.uleb128 .LVU435
.LLST66:
	.byte	0x6
	.quad	.LVL110
	.byte	0x4
	.uleb128 .LVL110-.LVL110
	.uleb128 .LVL111-.LVL110
	.uleb128 0x1
	.byte	0x50
	.byte	0x4
	.uleb128 .LVL113-.LVL110
	.uleb128 .LVL114-.LVL110
	.uleb128 0x1
	.byte	0x50
	.byte	0
.LVUS69:
	.uleb128 .LVU414
	.uleb128 .LVU429
.LLST69:
	.byte	0x8
	.quad	.LVL110
	.uleb128 .LVL113-.LVL110
	.uleb128 0x6
	.byte	0xa0
	.secrel32	.Ldebug_info0+2096
	.sleb128 0
	.byte	0
.LVUS70:
	.uleb128 .LVU416
	.uleb128 .LVU424
	.uleb128 .LVU424
	.uleb128 .LVU429
.LLST70:
	.byte	0x6
	.quad	.LVL110
	.byte	0x4
	.uleb128 .LVL110-.LVL110
	.uleb128 .LVL112-.LVL110
	.uleb128 0x1
	.byte	0x50
	.byte	0x4
	.uleb128 .LVL112-.LVL110
	.uleb128 .LVL113-.LVL110
	.uleb128 0x1
	.byte	0x51
	.byte	0
.LVUS72:
	.uleb128 .LVU435
	.uleb128 .LVU443
	.uleb128 .LVU468
	.uleb128 .LVU470
.LLST72:
	.byte	0x6
	.quad	.LVL114
	.byte	0x4
	.uleb128 .LVL114-.LVL114
	.uleb128 .LVL117-.LVL114
	.uleb128 0x2
	.byte	0x31
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL122-.LVL114
	.uleb128 .LVL123-.LVL114
	.uleb128 0x1
	.byte	0x59
	.byte	0
.LVUS74:
	.uleb128 .LVU441
	.uleb128 .LVU443
	.uleb128 .LVU454
	.uleb128 .LVU463
	.uleb128 .LVU463
	.uleb128 .LVU465
	.uleb128 .LVU465
	.uleb128 .LVU466
.LLST74:
	.byte	0x6
	.quad	.LVL116
	.byte	0x4
	.uleb128 .LVL116-.LVL116
	.uleb128 .LVL117-.LVL116
	.uleb128 0x2
	.byte	0x31
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL118-.LVL116
	.uleb128 .LVL119-.LVL116
	.uleb128 0x1
	.byte	0x50
	.byte	0x4
	.uleb128 .LVL119-.LVL116
	.uleb128 .LVL120-.LVL116
	.uleb128 0x3
	.byte	0x70
	.sleb128 1
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL120-.LVL116
	.uleb128 .LVL121-.LVL116
	.uleb128 0x1
	.byte	0x50
	.byte	0
.LVUS36:
	.uleb128 0
	.uleb128 .LVU203
	.uleb128 .LVU203
	.uleb128 .LVU218
	.uleb128 .LVU218
	.uleb128 .LVU221
	.uleb128 .LVU221
	.uleb128 0
.LLST36:
	.byte	0x6
	.quad	.LVL54
	.byte	0x4
	.uleb128 .LVL54-.LVL54
	.uleb128 .LVL55-1-.LVL54
	.uleb128 0x1
	.byte	0x52
	.byte	0x4
	.uleb128 .LVL55-1-.LVL54
	.uleb128 .LVL59-.LVL54
	.uleb128 0x1
	.byte	0x53
	.byte	0x4
	.uleb128 .LVL59-.LVL54
	.uleb128 .LVL62-.LVL54
	.uleb128 0x4
	.byte	0xa3
	.uleb128 0x1
	.byte	0x52
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL62-.LVL54
	.uleb128 .LFE33-.LVL54
	.uleb128 0x1
	.byte	0x53
	.byte	0
.LVUS37:
	.uleb128 0
	.uleb128 .LVU203
	.uleb128 .LVU203
	.uleb128 .LVU219
	.uleb128 .LVU219
	.uleb128 .LVU221
	.uleb128 .LVU221
	.uleb128 0
.LLST37:
	.byte	0x6
	.quad	.LVL54
	.byte	0x4
	.uleb128 .LVL54-.LVL54
	.uleb128 .LVL55-1-.LVL54
	.uleb128 0x1
	.byte	0x51
	.byte	0x4
	.uleb128 .LVL55-1-.LVL54
	.uleb128 .LVL60-.LVL54
	.uleb128 0x1
	.byte	0x54
	.byte	0x4
	.uleb128 .LVL60-.LVL54
	.uleb128 .LVL62-.LVL54
	.uleb128 0x4
	.byte	0xa3
	.uleb128 0x1
	.byte	0x51
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL62-.LVL54
	.uleb128 .LFE33-.LVL54
	.uleb128 0x1
	.byte	0x54
	.byte	0
.LVUS38:
	.uleb128 .LVU207
	.uleb128 .LVU209
	.uleb128 .LVU209
	.uleb128 .LVU220
	.uleb128 .LVU221
	.uleb128 0
.LLST38:
	.byte	0x6
	.quad	.LVL57
	.byte	0x4
	.uleb128 .LVL57-.LVL57
	.uleb128 .LVL58-1-.LVL57
	.uleb128 0x1
	.byte	0x50
	.byte	0x4
	.uleb128 .LVL58-1-.LVL57
	.uleb128 .LVL61-.LVL57
	.uleb128 0x1
	.byte	0x56
	.byte	0x4
	.uleb128 .LVL62-.LVL57
	.uleb128 .LFE33-.LVL57
	.uleb128 0x1
	.byte	0x56
	.byte	0
.LVUS34:
	.uleb128 0
	.uleb128 .LVU188
	.uleb128 .LVU188
	.uleb128 .LVU193
	.uleb128 .LVU193
	.uleb128 .LVU194
	.uleb128 .LVU194
	.uleb128 0
.LLST34:
	.byte	0x6
	.quad	.LVL46
	.byte	0x4
	.uleb128 .LVL46-.LVL46
	.uleb128 .LVL48-1-.LVL46
	.uleb128 0x1
	.byte	0x52
	.byte	0x4
	.uleb128 .LVL48-1-.LVL46
	.uleb128 .LVL52-.LVL46
	.uleb128 0x1
	.byte	0x53
	.byte	0x4
	.uleb128 .LVL52-.LVL46
	.uleb128 .LVL53-1-.LVL46
	.uleb128 0x1
	.byte	0x59
	.byte	0x4
	.uleb128 .LVL53-1-.LVL46
	.uleb128 .LFE32-.LVL46
	.uleb128 0x4
	.byte	0xa3
	.uleb128 0x1
	.byte	0x52
	.byte	0x9f
	.byte	0
.LVUS35:
	.uleb128 0
	.uleb128 .LVU187
	.uleb128 .LVU187
	.uleb128 .LVU188
	.uleb128 .LVU188
	.uleb128 0
.LLST35:
	.byte	0x6
	.quad	.LVL46
	.byte	0x4
	.uleb128 .LVL46-.LVL46
	.uleb128 .LVL47-.LVL46
	.uleb128 0x1
	.byte	0x51
	.byte	0x4
	.uleb128 .LVL47-.LVL46
	.uleb128 .LVL48-1-.LVL46
	.uleb128 0x1
	.byte	0x58
	.byte	0x4
	.uleb128 .LVL48-1-.LVL46
	.uleb128 .LFE32-.LVL46
	.uleb128 0x4
	.byte	0xa3
	.uleb128 0x1
	.byte	0x51
	.byte	0x9f
	.byte	0
.LVUS39:
	.uleb128 0
	.uleb128 .LVU237
	.uleb128 .LVU237
	.uleb128 0
.LLST39:
	.byte	0x6
	.quad	.LVL63
	.byte	0x4
	.uleb128 .LVL63-.LVL63
	.uleb128 .LVL65-.LVL63
	.uleb128 0x1
	.byte	0x52
	.byte	0x4
	.uleb128 .LVL65-.LVL63
	.uleb128 .LFE30-.LVL63
	.uleb128 0x4
	.byte	0xa3
	.uleb128 0x1
	.byte	0x52
	.byte	0x9f
	.byte	0
.LVUS40:
	.uleb128 0
	.uleb128 .LVU237
	.uleb128 .LVU237
	.uleb128 0
.LLST40:
	.byte	0x6
	.quad	.LVL63
	.byte	0x4
	.uleb128 .LVL63-.LVL63
	.uleb128 .LVL65-.LVL63
	.uleb128 0x1
	.byte	0x51
	.byte	0x4
	.uleb128 .LVL65-.LVL63
	.uleb128 .LFE30-.LVL63
	.uleb128 0x3
	.byte	0x7a
	.sleb128 1
	.byte	0x9f
	.byte	0
.LVUS41:
	.uleb128 0
	.uleb128 .LVU246
	.uleb128 .LVU246
	.uleb128 .LVU249
	.uleb128 .LVU249
	.uleb128 0
.LLST41:
	.byte	0x6
	.quad	.LVL63
	.byte	0x4
	.uleb128 .LVL63-.LVL63
	.uleb128 .LVL68-.LVL63
	.uleb128 0x1
	.byte	0x58
	.byte	0x4
	.uleb128 .LVL68-.LVL63
	.uleb128 .LVL69-.LVL63
	.uleb128 0x1
	.byte	0x50
	.byte	0x4
	.uleb128 .LVL69-.LVL63
	.uleb128 .LFE30-.LVL63
	.uleb128 0x1
	.byte	0x58
	.byte	0
.LVUS43:
	.uleb128 .LVU229
	.uleb128 .LVU237
	.uleb128 .LVU237
	.uleb128 .LVU280
	.uleb128 .LVU280
	.uleb128 .LVU281
	.uleb128 .LVU281
	.uleb128 .LVU282
	.uleb128 .LVU284
	.uleb128 0
.LLST43:
	.byte	0x6
	.quad	.LVL64
	.byte	0x4
	.uleb128 .LVL64-.LVL64
	.uleb128 .LVL65-.LVL64
	.uleb128 0x2
	.byte	0x31
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL65-.LVL64
	.uleb128 .LVL72-.LVL64
	.uleb128 0x1
	.byte	0x5b
	.byte	0x4
	.uleb128 .LVL72-.LVL64
	.uleb128 .LVL73-.LVL64
	.uleb128 0x3
	.byte	0x7b
	.sleb128 1
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL73-.LVL64
	.uleb128 .LVL74-.LVL64
	.uleb128 0x1
	.byte	0x5b
	.byte	0x4
	.uleb128 .LVL75-.LVL64
	.uleb128 .LFE30-.LVL64
	.uleb128 0x1
	.byte	0x5b
	.byte	0
.LVUS45:
	.uleb128 .LVU237
	.uleb128 .LVU241
	.uleb128 .LVU241
	.uleb128 .LVU276
	.uleb128 .LVU276
	.uleb128 .LVU278
	.uleb128 .LVU278
	.uleb128 .LVU282
	.uleb128 .LVU284
	.uleb128 0
.LLST45:
	.byte	0x6
	.quad	.LVL65
	.byte	0x4
	.uleb128 .LVL65-.LVL65
	.uleb128 .LVL66-.LVL65
	.uleb128 0x2
	.byte	0x31
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL66-.LVL65
	.uleb128 .LVL70-.LVL65
	.uleb128 0x1
	.byte	0x51
	.byte	0x4
	.uleb128 .LVL70-.LVL65
	.uleb128 .LVL71-.LVL65
	.uleb128 0x3
	.byte	0x71
	.sleb128 -1
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL71-.LVL65
	.uleb128 .LVL74-.LVL65
	.uleb128 0x1
	.byte	0x51
	.byte	0x4
	.uleb128 .LVL75-.LVL65
	.uleb128 .LFE30-.LVL65
	.uleb128 0x1
	.byte	0x51
	.byte	0
.LVUS47:
	.uleb128 .LVU243
	.uleb128 .LVU282
	.uleb128 .LVU284
	.uleb128 0
.LLST47:
	.byte	0x6
	.quad	.LVL67
	.byte	0x4
	.uleb128 .LVL67-.LVL67
	.uleb128 .LVL74-.LVL67
	.uleb128 0x1
	.byte	0x61
	.byte	0x4
	.uleb128 .LVL75-.LVL67
	.uleb128 .LFE30-.LVL67
	.uleb128 0x1
	.byte	0x61
	.byte	0
.LVUS25:
	.uleb128 0
	.uleb128 .LVU161
	.uleb128 .LVU161
	.uleb128 .LVU162
	.uleb128 .LVU162
	.uleb128 .LVU179
	.uleb128 .LVU179
	.uleb128 0
.LLST25:
	.byte	0x6
	.quad	.LVL33
	.byte	0x4
	.uleb128 .LVL33-.LVL33
	.uleb128 .LVL35-.LVL33
	.uleb128 0x1
	.byte	0x52
	.byte	0x4
	.uleb128 .LVL35-.LVL33
	.uleb128 .LVL36-.LVL33
	.uleb128 0x1
	.byte	0x50
	.byte	0x4
	.uleb128 .LVL36-.LVL33
	.uleb128 .LVL45-.LVL33
	.uleb128 0x4
	.byte	0xa3
	.uleb128 0x1
	.byte	0x52
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL45-.LVL33
	.uleb128 .LFE29-.LVL33
	.uleb128 0x1
	.byte	0x50
	.byte	0
.LVUS26:
	.uleb128 0
	.uleb128 .LVU162
	.uleb128 .LVU162
	.uleb128 .LVU179
	.uleb128 .LVU179
	.uleb128 0
.LLST26:
	.byte	0x6
	.quad	.LVL33
	.byte	0x4
	.uleb128 .LVL33-.LVL33
	.uleb128 .LVL36-.LVL33
	.uleb128 0x1
	.byte	0x51
	.byte	0x4
	.uleb128 .LVL36-.LVL33
	.uleb128 .LVL45-.LVL33
	.uleb128 0x3
	.byte	0x78
	.sleb128 1
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL45-.LVL33
	.uleb128 .LFE29-.LVL33
	.uleb128 0x1
	.byte	0x51
	.byte	0
.LVUS27:
	.uleb128 .LVU153
	.uleb128 .LVU162
	.uleb128 .LVU162
	.uleb128 .LVU179
	.uleb128 .LVU179
	.uleb128 0
.LLST27:
	.byte	0x6
	.quad	.LVL34
	.byte	0x4
	.uleb128 .LVL34-.LVL34
	.uleb128 .LVL36-.LVL34
	.uleb128 0x6
	.byte	0x9e
	.uleb128 0x4
	.long	0
	.byte	0x4
	.uleb128 .LVL36-.LVL34
	.uleb128 .LVL45-.LVL34
	.uleb128 0x1
	.byte	0x61
	.byte	0x4
	.uleb128 .LVL45-.LVL34
	.uleb128 .LFE29-.LVL34
	.uleb128 0x6
	.byte	0x9e
	.uleb128 0x4
	.long	0
	.byte	0
.LVUS29:
	.uleb128 .LVU153
	.uleb128 .LVU162
	.uleb128 .LVU162
	.uleb128 .LVU176
	.uleb128 .LVU176
	.uleb128 .LVU177
	.uleb128 .LVU177
	.uleb128 .LVU179
	.uleb128 .LVU179
	.uleb128 0
.LLST29:
	.byte	0x6
	.quad	.LVL34
	.byte	0x4
	.uleb128 .LVL34-.LVL34
	.uleb128 .LVL36-.LVL34
	.uleb128 0x2
	.byte	0x31
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL36-.LVL34
	.uleb128 .LVL43-.LVL34
	.uleb128 0x1
	.byte	0x59
	.byte	0x4
	.uleb128 .LVL43-.LVL34
	.uleb128 .LVL44-.LVL34
	.uleb128 0x3
	.byte	0x79
	.sleb128 1
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL44-.LVL34
	.uleb128 .LVL45-.LVL34
	.uleb128 0x1
	.byte	0x59
	.byte	0x4
	.uleb128 .LVL45-.LVL34
	.uleb128 .LFE29-.LVL34
	.uleb128 0x2
	.byte	0x31
	.byte	0x9f
	.byte	0
.LVUS31:
	.uleb128 .LVU162
	.uleb128 .LVU166
	.uleb128 .LVU167
	.uleb128 .LVU171
	.uleb128 .LVU171
	.uleb128 .LVU174
	.uleb128 .LVU174
	.uleb128 .LVU179
.LLST31:
	.byte	0x6
	.quad	.LVL36
	.byte	0x4
	.uleb128 .LVL36-.LVL36
	.uleb128 .LVL37-.LVL36
	.uleb128 0x2
	.byte	0x31
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL38-.LVL36
	.uleb128 .LVL40-.LVL36
	.uleb128 0x1
	.byte	0x50
	.byte	0x4
	.uleb128 .LVL40-.LVL36
	.uleb128 .LVL42-.LVL36
	.uleb128 0x3
	.byte	0x70
	.sleb128 -1
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL42-.LVL36
	.uleb128 .LVL45-.LVL36
	.uleb128 0x1
	.byte	0x50
	.byte	0
.LVUS33:
	.uleb128 .LVU169
	.uleb128 .LVU172
.LLST33:
	.byte	0x8
	.quad	.LVL39
	.uleb128 .LVL41-.LVL39
	.uleb128 0x1
	.byte	0x62
	.byte	0
.LVUS18:
	.uleb128 0
	.uleb128 .LVU128
	.uleb128 .LVU128
	.uleb128 .LVU129
	.uleb128 .LVU129
	.uleb128 .LVU145
	.uleb128 .LVU145
	.uleb128 0
.LLST18:
	.byte	0x6
	.quad	.LVL22
	.byte	0x4
	.uleb128 .LVL22-.LVL22
	.uleb128 .LVL24-.LVL22
	.uleb128 0x1
	.byte	0x52
	.byte	0x4
	.uleb128 .LVL24-.LVL22
	.uleb128 .LVL25-.LVL22
	.uleb128 0x1
	.byte	0x50
	.byte	0x4
	.uleb128 .LVL25-.LVL22
	.uleb128 .LVL32-.LVL22
	.uleb128 0x4
	.byte	0xa3
	.uleb128 0x1
	.byte	0x52
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL32-.LVL22
	.uleb128 .LFE28-.LVL22
	.uleb128 0x1
	.byte	0x50
	.byte	0
.LVUS19:
	.uleb128 0
	.uleb128 .LVU129
	.uleb128 .LVU129
	.uleb128 .LVU145
	.uleb128 .LVU145
	.uleb128 0
.LLST19:
	.byte	0x6
	.quad	.LVL22
	.byte	0x4
	.uleb128 .LVL22-.LVL22
	.uleb128 .LVL25-.LVL22
	.uleb128 0x1
	.byte	0x51
	.byte	0x4
	.uleb128 .LVL25-.LVL22
	.uleb128 .LVL32-.LVL22
	.uleb128 0x3
	.byte	0x78
	.sleb128 1
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL32-.LVL22
	.uleb128 .LFE28-.LVL22
	.uleb128 0x1
	.byte	0x51
	.byte	0
.LVUS20:
	.uleb128 .LVU120
	.uleb128 .LVU129
	.uleb128 .LVU129
	.uleb128 .LVU145
	.uleb128 .LVU145
	.uleb128 0
.LLST20:
	.byte	0x6
	.quad	.LVL23
	.byte	0x4
	.uleb128 .LVL23-.LVL23
	.uleb128 .LVL25-.LVL23
	.uleb128 0xa
	.byte	0x9e
	.uleb128 0x8
	.long	0
	.long	0
	.byte	0x4
	.uleb128 .LVL25-.LVL23
	.uleb128 .LVL32-.LVL23
	.uleb128 0x1
	.byte	0x61
	.byte	0x4
	.uleb128 .LVL32-.LVL23
	.uleb128 .LFE28-.LVL23
	.uleb128 0xa
	.byte	0x9e
	.uleb128 0x8
	.long	0
	.long	0
	.byte	0
.LVUS22:
	.uleb128 .LVU120
	.uleb128 .LVU129
	.uleb128 .LVU129
	.uleb128 .LVU142
	.uleb128 .LVU142
	.uleb128 .LVU143
	.uleb128 .LVU143
	.uleb128 .LVU145
	.uleb128 .LVU145
	.uleb128 0
.LLST22:
	.byte	0x6
	.quad	.LVL23
	.byte	0x4
	.uleb128 .LVL23-.LVL23
	.uleb128 .LVL25-.LVL23
	.uleb128 0x2
	.byte	0x31
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL25-.LVL23
	.uleb128 .LVL30-.LVL23
	.uleb128 0x1
	.byte	0x59
	.byte	0x4
	.uleb128 .LVL30-.LVL23
	.uleb128 .LVL31-.LVL23
	.uleb128 0x3
	.byte	0x79
	.sleb128 1
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL31-.LVL23
	.uleb128 .LVL32-.LVL23
	.uleb128 0x1
	.byte	0x59
	.byte	0x4
	.uleb128 .LVL32-.LVL23
	.uleb128 .LFE28-.LVL23
	.uleb128 0x2
	.byte	0x31
	.byte	0x9f
	.byte	0
.LVUS24:
	.uleb128 .LVU129
	.uleb128 .LVU132
	.uleb128 .LVU133
	.uleb128 .LVU136
	.uleb128 .LVU136
	.uleb128 .LVU140
	.uleb128 .LVU140
	.uleb128 .LVU145
.LLST24:
	.byte	0x6
	.quad	.LVL25
	.byte	0x4
	.uleb128 .LVL25-.LVL25
	.uleb128 .LVL26-.LVL25
	.uleb128 0x2
	.byte	0x31
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL27-.LVL25
	.uleb128 .LVL28-.LVL25
	.uleb128 0x1
	.byte	0x50
	.byte	0x4
	.uleb128 .LVL28-.LVL25
	.uleb128 .LVL29-.LVL25
	.uleb128 0x3
	.byte	0x70
	.sleb128 -1
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL29-.LVL25
	.uleb128 .LVL32-.LVL25
	.uleb128 0x1
	.byte	0x50
	.byte	0
.LVUS0:
	.uleb128 0
	.uleb128 .LVU12
	.uleb128 .LVU12
	.uleb128 0
.LLST0:
	.byte	0x6
	.quad	.LVL0
	.byte	0x4
	.uleb128 .LVL0-.LVL0
	.uleb128 .LVL2-.LVL0
	.uleb128 0x1
	.byte	0x52
	.byte	0x4
	.uleb128 .LVL2-.LVL0
	.uleb128 .LFE27-.LVL0
	.uleb128 0x2
	.byte	0x91
	.sleb128 0
	.byte	0
.LVUS1:
	.uleb128 0
	.uleb128 .LVU14
	.uleb128 .LVU14
	.uleb128 0
.LLST1:
	.byte	0x6
	.quad	.LVL0
	.byte	0x4
	.uleb128 .LVL0-.LVL0
	.uleb128 .LVL4-.LVL0
	.uleb128 0x1
	.byte	0x51
	.byte	0x4
	.uleb128 .LVL4-.LVL0
	.uleb128 .LFE27-.LVL0
	.uleb128 0x4
	.byte	0xa3
	.uleb128 0x1
	.byte	0x51
	.byte	0x9f
	.byte	0
.LVUS2:
	.uleb128 0
	.uleb128 .LVU13
	.uleb128 .LVU13
	.uleb128 0
.LLST2:
	.byte	0x6
	.quad	.LVL0
	.byte	0x4
	.uleb128 .LVL0-.LVL0
	.uleb128 .LVL3-.LVL0
	.uleb128 0x1
	.byte	0x58
	.byte	0x4
	.uleb128 .LVL3-.LVL0
	.uleb128 .LFE27-.LVL0
	.uleb128 0x2
	.byte	0x91
	.sleb128 16
	.byte	0
.LVUS3:
	.uleb128 0
	.uleb128 .LVU15
	.uleb128 .LVU15
	.uleb128 .LVU112
	.uleb128 .LVU112
	.uleb128 0
.LLST3:
	.byte	0x6
	.quad	.LVL0
	.byte	0x4
	.uleb128 .LVL0-.LVL0
	.uleb128 .LVL5-.LVL0
	.uleb128 0x1
	.byte	0x59
	.byte	0x4
	.uleb128 .LVL5-.LVL0
	.uleb128 .LVL20-.LVL0
	.uleb128 0x8
	.byte	0x91
	.sleb128 -156
	.byte	0x94
	.byte	0x4
	.byte	0x23
	.uleb128 0x2
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL20-.LVL0
	.uleb128 .LFE27-.LVL0
	.uleb128 0x8
	.byte	0x91
	.sleb128 -176
	.byte	0x94
	.byte	0x4
	.byte	0x23
	.uleb128 0x1
	.byte	0x9f
	.byte	0
.LVUS5:
	.uleb128 .LVU4
	.uleb128 .LVU15
	.uleb128 .LVU15
	.uleb128 .LVU109
	.uleb128 .LVU111
	.uleb128 .LVU112
	.uleb128 .LVU114
	.uleb128 0
.LLST5:
	.byte	0x6
	.quad	.LVL1
	.byte	0x4
	.uleb128 .LVL1-.LVL1
	.uleb128 .LVL5-.LVL1
	.uleb128 0x2
	.byte	0x31
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL5-.LVL1
	.uleb128 .LVL18-.LVL1
	.uleb128 0x3
	.byte	0x91
	.sleb128 -188
	.byte	0x4
	.uleb128 .LVL19-.LVL1
	.uleb128 .LVL20-.LVL1
	.uleb128 0x1
	.byte	0x50
	.byte	0x4
	.uleb128 .LVL21-.LVL1
	.uleb128 .LFE27-.LVL1
	.uleb128 0x3
	.byte	0x91
	.sleb128 -188
	.byte	0
.LVUS7:
	.uleb128 .LVU15
	.uleb128 .LVU18
	.uleb128 .LVU64
	.uleb128 .LVU103
	.uleb128 .LVU103
	.uleb128 .LVU105
	.uleb128 .LVU105
	.uleb128 .LVU107
	.uleb128 .LVU114
	.uleb128 0
.LLST7:
	.byte	0x6
	.quad	.LVL5
	.byte	0x4
	.uleb128 .LVL5-.LVL5
	.uleb128 .LVL6-.LVL5
	.uleb128 0x2
	.byte	0x31
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL10-.LVL5
	.uleb128 .LVL14-.LVL5
	.uleb128 0x1
	.byte	0x50
	.byte	0x4
	.uleb128 .LVL14-.LVL5
	.uleb128 .LVL15-.LVL5
	.uleb128 0x3
	.byte	0x70
	.sleb128 1
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL15-.LVL5
	.uleb128 .LVL17-.LVL5
	.uleb128 0x1
	.byte	0x50
	.byte	0x4
	.uleb128 .LVL21-.LVL5
	.uleb128 .LFE27-.LVL5
	.uleb128 0x2
	.byte	0x31
	.byte	0x9f
	.byte	0
.LVUS9:
	.uleb128 .LVU66
	.uleb128 .LVU106
	.uleb128 .LVU106
	.uleb128 .LVU107
.LLST9:
	.byte	0x6
	.quad	.LVL10
	.byte	0x4
	.uleb128 .LVL10-.LVL10
	.uleb128 .LVL16-.LVL10
	.uleb128 0x1
	.byte	0x65
	.byte	0x4
	.uleb128 .LVL16-.LVL10
	.uleb128 .LVL17-.LVL10
	.uleb128 0x1
	.byte	0x61
	.byte	0
.LVUS10:
	.uleb128 .LVU67
	.uleb128 .LVU69
.LLST10:
	.byte	0x8
	.quad	.LVL10
	.uleb128 .LVL11-.LVL10
	.uleb128 0x1
	.byte	0x61
	.byte	0
.LVUS11:
	.uleb128 .LVU73
	.uleb128 .LVU107
.LLST11:
	.byte	0x8
	.quad	.LVL12
	.uleb128 .LVL17-.LVL12
	.uleb128 0x1
	.byte	0x67
	.byte	0
.LVUS12:
	.uleb128 .LVU74
	.uleb128 .LVU105
	.uleb128 .LVU105
	.uleb128 .LVU107
.LLST12:
	.byte	0x6
	.quad	.LVL12
	.byte	0x4
	.uleb128 .LVL12-.LVL12
	.uleb128 .LVL15-.LVL12
	.uleb128 0x7
	.byte	0x70
	.sleb128 0
	.byte	0x32
	.byte	0x24
	.byte	0x7b
	.sleb128 0
	.byte	0x22
	.byte	0x4
	.uleb128 .LVL15-.LVL12
	.uleb128 .LVL17-.LVL12
	.uleb128 0x7
	.byte	0x70
	.sleb128 -1
	.byte	0x32
	.byte	0x24
	.byte	0x7b
	.sleb128 0
	.byte	0x22
	.byte	0
.LVUS13:
	.uleb128 .LVU75
	.uleb128 .LVU105
	.uleb128 .LVU105
	.uleb128 .LVU107
.LLST13:
	.byte	0x6
	.quad	.LVL12
	.byte	0x4
	.uleb128 .LVL12-.LVL12
	.uleb128 .LVL15-.LVL12
	.uleb128 0x7
	.byte	0x70
	.sleb128 0
	.byte	0x32
	.byte	0x24
	.byte	0x79
	.sleb128 0
	.byte	0x22
	.byte	0x4
	.uleb128 .LVL15-.LVL12
	.uleb128 .LVL17-.LVL12
	.uleb128 0x7
	.byte	0x70
	.sleb128 -1
	.byte	0x32
	.byte	0x24
	.byte	0x79
	.sleb128 0
	.byte	0x22
	.byte	0
.LVUS14:
	.uleb128 .LVU77
	.uleb128 .LVU106
	.uleb128 .LVU106
	.uleb128 .LVU107
.LLST14:
	.byte	0x6
	.quad	.LVL12
	.byte	0x4
	.uleb128 .LVL12-.LVL12
	.uleb128 .LVL16-.LVL12
	.uleb128 0x10
	.byte	0xa5
	.uleb128 0x15
	.uleb128 0x6a
	.byte	0xa5
	.uleb128 0x17
	.uleb128 0x6a
	.byte	0x22
	.byte	0xa4
	.uleb128 0x6a
	.byte	0x4
	.long	0x3f000000
	.byte	0x1e
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL16-.LVL12
	.uleb128 .LVL17-.LVL12
	.uleb128 0x10
	.byte	0xa5
	.uleb128 0x11
	.uleb128 0x6a
	.byte	0xa5
	.uleb128 0x17
	.uleb128 0x6a
	.byte	0x22
	.byte	0xa4
	.uleb128 0x6a
	.byte	0x4
	.long	0x3f000000
	.byte	0x1e
	.byte	0x9f
	.byte	0
.LVUS15:
	.uleb128 .LVU78
	.uleb128 .LVU105
	.uleb128 .LVU105
	.uleb128 .LVU106
	.uleb128 .LVU106
	.uleb128 .LVU107
.LLST15:
	.byte	0x6
	.quad	.LVL12
	.byte	0x4
	.uleb128 .LVL12-.LVL12
	.uleb128 .LVL15-.LVL12
	.uleb128 0x17
	.byte	0x70
	.sleb128 0
	.byte	0x32
	.byte	0x24
	.byte	0x7b
	.sleb128 0
	.byte	0x22
	.byte	0xa6
	.byte	0x4
	.uleb128 0x6a
	.byte	0xa5
	.uleb128 0x15
	.uleb128 0x6a
	.byte	0x22
	.byte	0xa4
	.uleb128 0x6a
	.byte	0x4
	.long	0x3f000000
	.byte	0x1e
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL15-.LVL12
	.uleb128 .LVL16-.LVL12
	.uleb128 0x17
	.byte	0x70
	.sleb128 -1
	.byte	0x32
	.byte	0x24
	.byte	0x7b
	.sleb128 0
	.byte	0x22
	.byte	0xa6
	.byte	0x4
	.uleb128 0x6a
	.byte	0xa5
	.uleb128 0x15
	.uleb128 0x6a
	.byte	0x22
	.byte	0xa4
	.uleb128 0x6a
	.byte	0x4
	.long	0x3f000000
	.byte	0x1e
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL16-.LVL12
	.uleb128 .LVL17-.LVL12
	.uleb128 0x17
	.byte	0x70
	.sleb128 -1
	.byte	0x32
	.byte	0x24
	.byte	0x7b
	.sleb128 0
	.byte	0x22
	.byte	0xa6
	.byte	0x4
	.uleb128 0x6a
	.byte	0xa5
	.uleb128 0x11
	.uleb128 0x6a
	.byte	0x22
	.byte	0xa4
	.uleb128 0x6a
	.byte	0x4
	.long	0x3f000000
	.byte	0x1e
	.byte	0x9f
	.byte	0
.LVUS16:
	.uleb128 .LVU79
	.uleb128 .LVU105
	.uleb128 .LVU105
	.uleb128 .LVU106
	.uleb128 .LVU106
	.uleb128 .LVU107
.LLST16:
	.byte	0x6
	.quad	.LVL12
	.byte	0x4
	.uleb128 .LVL12-.LVL12
	.uleb128 .LVL15-.LVL12
	.uleb128 0x17
	.byte	0x70
	.sleb128 0
	.byte	0x32
	.byte	0x24
	.byte	0x79
	.sleb128 0
	.byte	0x22
	.byte	0xa6
	.byte	0x4
	.uleb128 0x6a
	.byte	0xa5
	.uleb128 0x15
	.uleb128 0x6a
	.byte	0x22
	.byte	0xa4
	.uleb128 0x6a
	.byte	0x4
	.long	0x3f000000
	.byte	0x1e
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL15-.LVL12
	.uleb128 .LVL16-.LVL12
	.uleb128 0x17
	.byte	0x70
	.sleb128 -1
	.byte	0x32
	.byte	0x24
	.byte	0x79
	.sleb128 0
	.byte	0x22
	.byte	0xa6
	.byte	0x4
	.uleb128 0x6a
	.byte	0xa5
	.uleb128 0x15
	.uleb128 0x6a
	.byte	0x22
	.byte	0xa4
	.uleb128 0x6a
	.byte	0x4
	.long	0x3f000000
	.byte	0x1e
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL16-.LVL12
	.uleb128 .LVL17-.LVL12
	.uleb128 0x17
	.byte	0x70
	.sleb128 -1
	.byte	0x32
	.byte	0x24
	.byte	0x79
	.sleb128 0
	.byte	0x22
	.byte	0xa6
	.byte	0x4
	.uleb128 0x6a
	.byte	0xa5
	.uleb128 0x11
	.uleb128 0x6a
	.byte	0x22
	.byte	0xa4
	.uleb128 0x6a
	.byte	0x4
	.long	0x3f000000
	.byte	0x1e
	.byte	0x9f
	.byte	0
.LVUS17:
	.uleb128 .LVU80
	.uleb128 .LVU90
	.uleb128 .LVU90
	.uleb128 .LVU107
.LLST17:
	.byte	0x6
	.quad	.LVL12
	.byte	0x4
	.uleb128 .LVL12-.LVL12
	.uleb128 .LVL13-.LVL12
	.uleb128 0x1
	.byte	0x66
	.byte	0x4
	.uleb128 .LVL13-.LVL12
	.uleb128 .LVL17-.LVL12
	.uleb128 0x1
	.byte	0x68
	.byte	0
.Ldebug_loc3:
	.section	.debug_aranges,"dr"
	.long	0x3c
	.word	0x2
	.secrel32	.Ldebug_info0
	.byte	0x8
	.byte	0
	.word	0
	.word	0
	.quad	.Ltext0
	.quad	.Letext0-.Ltext0
	.quad	.LFB35
	.quad	.LFE35-.LFB35
	.quad	0
	.quad	0
	.section	.debug_rnglists,"dr"
.Ldebug_ranges0:
	.long	.Ldebug_ranges3-.Ldebug_ranges2
.Ldebug_ranges2:
	.word	0x5
	.byte	0x8
	.byte	0
	.long	0
.LLRL4:
	.byte	0x5
	.quad	.LBB5
	.byte	0x4
	.uleb128 .LBB5-.LBB5
	.uleb128 .LBE5-.LBB5
	.byte	0x4
	.uleb128 .LBB13-.LBB5
	.uleb128 .LBE13-.LBB5
	.byte	0x4
	.uleb128 .LBB14-.LBB5
	.uleb128 .LBE14-.LBB5
	.byte	0
.LLRL6:
	.byte	0x5
	.quad	.LBB6
	.byte	0x4
	.uleb128 .LBB6-.LBB6
	.uleb128 .LBE6-.LBB6
	.byte	0x4
	.uleb128 .LBB11-.LBB6
	.uleb128 .LBE11-.LBB6
	.byte	0x4
	.uleb128 .LBB12-.LBB6
	.uleb128 .LBE12-.LBB6
	.byte	0
.LLRL8:
	.byte	0x5
	.quad	.LBB7
	.byte	0x4
	.uleb128 .LBB7-.LBB7
	.uleb128 .LBE7-.LBB7
	.byte	0x4
	.uleb128 .LBB8-.LBB7
	.uleb128 .LBE8-.LBB7
	.byte	0x4
	.uleb128 .LBB9-.LBB7
	.uleb128 .LBE9-.LBB7
	.byte	0x4
	.uleb128 .LBB10-.LBB7
	.uleb128 .LBE10-.LBB7
	.byte	0
.LLRL21:
	.byte	0x5
	.quad	.LBB15
	.byte	0x4
	.uleb128 .LBB15-.LBB15
	.uleb128 .LBE15-.LBB15
	.byte	0x4
	.uleb128 .LBB19-.LBB15
	.uleb128 .LBE19-.LBB15
	.byte	0x4
	.uleb128 .LBB20-.LBB15
	.uleb128 .LBE20-.LBB15
	.byte	0x4
	.uleb128 .LBB21-.LBB15
	.uleb128 .LBE21-.LBB15
	.byte	0
.LLRL23:
	.byte	0x5
	.quad	.LBB16
	.byte	0x4
	.uleb128 .LBB16-.LBB16
	.uleb128 .LBE16-.LBB16
	.byte	0x4
	.uleb128 .LBB17-.LBB16
	.uleb128 .LBE17-.LBB16
	.byte	0x4
	.uleb128 .LBB18-.LBB16
	.uleb128 .LBE18-.LBB16
	.byte	0
.LLRL28:
	.byte	0x5
	.quad	.LBB22
	.byte	0x4
	.uleb128 .LBB22-.LBB22
	.uleb128 .LBE22-.LBB22
	.byte	0x4
	.uleb128 .LBB29-.LBB22
	.uleb128 .LBE29-.LBB22
	.byte	0x4
	.uleb128 .LBB30-.LBB22
	.uleb128 .LBE30-.LBB22
	.byte	0x4
	.uleb128 .LBB31-.LBB22
	.uleb128 .LBE31-.LBB22
	.byte	0
.LLRL30:
	.byte	0x5
	.quad	.LBB23
	.byte	0x4
	.uleb128 .LBB23-.LBB23
	.uleb128 .LBE23-.LBB23
	.byte	0x4
	.uleb128 .LBB27-.LBB23
	.uleb128 .LBE27-.LBB23
	.byte	0x4
	.uleb128 .LBB28-.LBB23
	.uleb128 .LBE28-.LBB23
	.byte	0
.LLRL32:
	.byte	0x5
	.quad	.LBB24
	.byte	0x4
	.uleb128 .LBB24-.LBB24
	.uleb128 .LBE24-.LBB24
	.byte	0x4
	.uleb128 .LBB25-.LBB24
	.uleb128 .LBE25-.LBB24
	.byte	0x4
	.uleb128 .LBB26-.LBB24
	.uleb128 .LBE26-.LBB24
	.byte	0
.LLRL42:
	.byte	0x5
	.quad	.LBB32
	.byte	0x4
	.uleb128 .LBB32-.LBB32
	.uleb128 .LBE32-.LBB32
	.byte	0x4
	.uleb128 .LBB40-.LBB32
	.uleb128 .LBE40-.LBB32
	.byte	0x4
	.uleb128 .LBB41-.LBB32
	.uleb128 .LBE41-.LBB32
	.byte	0x4
	.uleb128 .LBB42-.LBB32
	.uleb128 .LBE42-.LBB32
	.byte	0
.LLRL44:
	.byte	0x5
	.quad	.LBB33
	.byte	0x4
	.uleb128 .LBB33-.LBB33
	.uleb128 .LBE33-.LBB33
	.byte	0x4
	.uleb128 .LBB38-.LBB33
	.uleb128 .LBE38-.LBB33
	.byte	0x4
	.uleb128 .LBB39-.LBB33
	.uleb128 .LBE39-.LBB33
	.byte	0
.LLRL46:
	.byte	0x5
	.quad	.LBB34
	.byte	0x4
	.uleb128 .LBB34-.LBB34
	.uleb128 .LBE34-.LBB34
	.byte	0x4
	.uleb128 .LBB35-.LBB34
	.uleb128 .LBE35-.LBB34
	.byte	0x4
	.uleb128 .LBB36-.LBB34
	.uleb128 .LBE36-.LBB34
	.byte	0x4
	.uleb128 .LBB37-.LBB34
	.uleb128 .LBE37-.LBB34
	.byte	0
.LLRL57:
	.byte	0x5
	.quad	.LBB61
	.byte	0x4
	.uleb128 .LBB61-.LBB61
	.uleb128 .LBE61-.LBB61
	.byte	0x4
	.uleb128 .LBB72-.LBB61
	.uleb128 .LBE72-.LBB61
	.byte	0x4
	.uleb128 .LBB73-.LBB61
	.uleb128 .LBE73-.LBB61
	.byte	0x4
	.uleb128 .LBB100-.LBB61
	.uleb128 .LBE100-.LBB61
	.byte	0x4
	.uleb128 .LBB101-.LBB61
	.uleb128 .LBE101-.LBB61
	.byte	0x4
	.uleb128 .LBB102-.LBB61
	.uleb128 .LBE102-.LBB61
	.byte	0
.LLRL63:
	.byte	0x5
	.quad	.LBB63
	.byte	0x4
	.uleb128 .LBB63-.LBB63
	.uleb128 .LBE63-.LBB63
	.byte	0x4
	.uleb128 .LBB64-.LBB63
	.uleb128 .LBE64-.LBB63
	.byte	0x4
	.uleb128 .LBB65-.LBB63
	.uleb128 .LBE65-.LBB63
	.byte	0x4
	.uleb128 .LBB66-.LBB63
	.uleb128 .LBE66-.LBB63
	.byte	0
.LLRL65:
	.byte	0x5
	.quad	.LBB74
	.byte	0x4
	.uleb128 .LBB74-.LBB74
	.uleb128 .LBE74-.LBB74
	.byte	0x4
	.uleb128 .LBB89-.LBB74
	.uleb128 .LBE89-.LBB74
	.byte	0
.LLRL67:
	.byte	0x5
	.quad	.LBB76
	.byte	0x4
	.uleb128 .LBB76-.LBB76
	.uleb128 .LBE76-.LBB76
	.byte	0x4
	.uleb128 .LBB81-.LBB76
	.uleb128 .LBE81-.LBB76
	.byte	0x4
	.uleb128 .LBB82-.LBB76
	.uleb128 .LBE82-.LBB76
	.byte	0
.LLRL68:
	.byte	0x5
	.quad	.LBB77
	.byte	0x4
	.uleb128 .LBB77-.LBB77
	.uleb128 .LBE77-.LBB77
	.byte	0x4
	.uleb128 .LBB80-.LBB77
	.uleb128 .LBE80-.LBB77
	.byte	0
.LLRL71:
	.byte	0x5
	.quad	.LBB84
	.byte	0x4
	.uleb128 .LBB84-.LBB84
	.uleb128 .LBE84-.LBB84
	.byte	0x4
	.uleb128 .LBB90-.LBB84
	.uleb128 .LBE90-.LBB84
	.byte	0
.LLRL73:
	.byte	0x5
	.quad	.LBB86
	.byte	0x4
	.uleb128 .LBB86-.LBB86
	.uleb128 .LBE86-.LBB86
	.byte	0x4
	.uleb128 .LBB87-.LBB86
	.uleb128 .LBE87-.LBB86
	.byte	0
.LLRL75:
	.byte	0x5
	.quad	.LBB91
	.byte	0x4
	.uleb128 .LBB91-.LBB91
	.uleb128 .LBE91-.LBB91
	.byte	0x4
	.uleb128 .LBB99-.LBB91
	.uleb128 .LBE99-.LBB91
	.byte	0
.LLRL77:
	.byte	0x5
	.quad	.LBB92
	.byte	0x4
	.uleb128 .LBB92-.LBB92
	.uleb128 .LBE92-.LBB92
	.byte	0x4
	.uleb128 .LBB98-.LBB92
	.uleb128 .LBE98-.LBB92
	.byte	0
.LLRL79:
	.byte	0x5
	.quad	.LBB93
	.byte	0x4
	.uleb128 .LBB93-.LBB93
	.uleb128 .LBE93-.LBB93
	.byte	0x4
	.uleb128 .LBB97-.LBB93
	.uleb128 .LBE97-.LBB93
	.byte	0
.LLRL84:
	.byte	0x7
	.quad	.Ltext0
	.uleb128 .Letext0-.Ltext0
	.byte	0x7
	.quad	.LFB35
	.uleb128 .LFE35-.LFB35
	.byte	0
.Ldebug_ranges3:
	.section	.debug_line,"dr"
.Ldebug_line0:
	.section	.debug_str,"dr"
.LASF2:
	.ascii "out_path\0"
	.section	.debug_line_str,"dr"
.LASF0:
	.ascii "steps/v5_restrict.c\0"
.LASF1:
	.ascii "C:\\Users\\serge\\OneDrive\\\320\224\320\276\320\272\321\203\320\274\320\265\320\275\321\202\321\213\\\320\237\321\200\320\276\320\265\320\272\321\202 \320\277\320\276 \321\203\320\274\320\276\320\273\321\207\320\260\320\275\320\270\321\216\\05-profiling\0"
	.def	"__main";	.scl	2;	.type	32;	.endef
	.ident	"GCC: (GNU) 16.2.0"
	.def	"fwrite";	.scl	2;	.type	32;	.endef
	.def	"strtol";	.scl	2;	.type	32;	.endef
	.def	"strcmp";	.scl	2;	.type	32;	.endef
	.def	"calloc";	.scl	2;	.type	32;	.endef
	.def	"malloc";	.scl	2;	.type	32;	.endef
	.def	"fopen";	.scl	2;	.type	32;	.endef
	.def	"fputc";	.scl	2;	.type	32;	.endef
	.def	"fclose";	.scl	2;	.type	32;	.endef
	.def	"free";	.scl	2;	.type	32;	.endef
