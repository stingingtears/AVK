	.file	"v3_row_step.c"
	.intel_syntax noprefix
	.text
.Ltext0:
	.cfi_sections	.debug_frame
	.file 0 "C:/Users/serge/OneDrive/\320\224\320\276\320\272\321\203\320\274\320\265\320\275\321\202\321\213/\320\237\321\200\320\276\320\265\320\272\321\202 \320\277\320\276 \321\203\320\274\320\276\320\273\321\207\320\260\320\275\320\270\321\216/05-profiling" "steps/v3_row_step.c"
	.p2align 4
	.def	"step";	.scl	3;	.type	32;	.endef
	.seh_proc	"step"
"step":
.LVL0:
.LFB27:
	.file 1 "steps/v3_row_step.c"
	.loc 1 81 74 view -0
	.cfi_startproc
	.loc 1 81 74 is_stmt 0 view .LVU1
	push	r12
	.seh_pushreg	r12
	.cfi_def_cfa_offset 16
	.cfi_offset 12, -16
	push	rbp
	.seh_pushreg	rbp
	.cfi_def_cfa_offset 24
	.cfi_offset 6, -24
	push	rdi
	.seh_pushreg	rdi
	.cfi_def_cfa_offset 32
	.cfi_offset 5, -32
	push	rsi
	.seh_pushreg	rsi
	.cfi_def_cfa_offset 40
	.cfi_offset 4, -40
	push	rbx
	.seh_pushreg	rbx
	.cfi_def_cfa_offset 48
	.cfi_offset 3, -48
	sub	rsp, 64
	.seh_stackalloc	64
	.cfi_def_cfa_offset 112
	movaps	XMMWORD PTR [rsp], xmm6
	.seh_savexmm	xmm6, 0
	movaps	XMMWORD PTR 16[rsp], xmm7
	.seh_savexmm	xmm7, 16
	movaps	XMMWORD PTR 32[rsp], xmm8
	.seh_savexmm	xmm8, 32
	movaps	XMMWORD PTR 48[rsp], xmm9
	.seh_savexmm	xmm9, 48
	.cfi_offset 23, -112
	.cfi_offset 24, -96
	.cfi_offset 25, -80
	.cfi_offset 26, -64
	.seh_endprologue
	.loc 1 82 5 is_stmt 1 view .LVU2
.LBB5:
	.loc 1 82 10 view .LVU3
.LVL1:
	.loc 1 82 23 discriminator 2 view .LVU4
	.loc 1 82 27 is_stmt 0 discriminator 2 view .LVU5
	lea	r12d, -1[r9]
	.loc 1 82 23 discriminator 2 view .LVU6
	cmp	r12d, 1
	jle	.L1
.LBB6:
.LBB7:
	.loc 1 84 36 view .LVU7
	mov	r9d, r9d
	.loc 1 84 36 view .LVU8
	mov	r10, rcx
	movss	xmm4, DWORD PTR .LC2[rip]
	.loc 1 86 19 discriminator 2 view .LVU9
	movss	xmm3, DWORD PTR .LC0[rip]
	lea	rdi, 0[0+r9*4]
	sal	r9, 3
.LVL2:
	.loc 1 86 19 discriminator 2 view .LVU10
.LBE7:
.LBE6:
	.loc 1 82 14 view .LVU11
	mov	ebp, 1
.LBB10:
.LBB8:
	.loc 1 86 19 discriminator 1 view .LVU12
	movss	xmm5, DWORD PTR .LC1[rip]
	lea	rbx, [r10+r9]
	lea	r11, [rdx+rdi]
	add	r9, r8
	lea	rcx, [rcx+rdi]
.LVL3:
	.loc 1 86 19 discriminator 1 view .LVU13
	lea	rdx, [r8+rdi]
.LVL4:
	.p2align 4
	.p2align 3
.L9:
	.loc 1 86 19 discriminator 1 view .LVU14
.LBE8:
	.loc 1 83 27 is_stmt 1 discriminator 2 view .LVU15
	mov	esi, r12d
.LBE10:
	.loc 1 82 14 is_stmt 0 view .LVU16
	mov	eax, 1
.LVL5:
	.p2align 4
	.p2align 3
.L8:
.LBB11:
.LBB9:
	.loc 1 84 13 is_stmt 1 view .LVU17
	.loc 1 86 13 view .LVU18
	.loc 1 86 19 is_stmt 0 discriminator 2 view .LVU19
	movaps	xmm8, xmm3
	.loc 1 86 47 view .LVU20
	cmp	DWORD PTR [rdx+rax*4], 0
	je	.L3
	.loc 1 86 19 discriminator 1 view .LVU21
	movaps	xmm8, xmm5
.L3:
.LVL6:
	.loc 1 87 13 is_stmt 1 view .LVU22
	.loc 1 87 19 is_stmt 0 discriminator 2 view .LVU23
	movaps	xmm9, xmm3
	.loc 1 87 51 view .LVU24
	cmp	DWORD PTR -4[rdx+rax*4], 0
	je	.L4
	.loc 1 87 19 discriminator 1 view .LVU25
	movaps	xmm9, xmm5
.L4:
.LVL7:
	.loc 1 88 13 is_stmt 1 view .LVU26
	.loc 1 88 19 is_stmt 0 discriminator 2 view .LVU27
	movaps	xmm6, xmm3
	.loc 1 88 51 view .LVU28
	cmp	DWORD PTR 4[rdx+rax*4], 0
	je	.L5
	.loc 1 88 19 discriminator 1 view .LVU29
	movaps	xmm6, xmm5
.L5:
.LVL8:
	.loc 1 89 13 is_stmt 1 view .LVU30
	.loc 1 89 19 is_stmt 0 discriminator 2 view .LVU31
	movaps	xmm2, xmm3
	.loc 1 89 59 view .LVU32
	cmp	DWORD PTR [r8+rax*4], 0
	je	.L6
	.loc 1 89 19 discriminator 1 view .LVU33
	movaps	xmm2, xmm5
.L6:
.LVL9:
	.loc 1 90 13 is_stmt 1 view .LVU34
	.loc 1 90 19 is_stmt 0 discriminator 2 view .LVU35
	movaps	xmm1, xmm3
	.loc 1 90 59 view .LVU36
	cmp	DWORD PTR [r9+rax*4], 0
	je	.L7
	.loc 1 90 19 discriminator 1 view .LVU37
	movaps	xmm1, xmm5
.L7:
.LVL10:
	.loc 1 92 13 is_stmt 1 view .LVU38
	.loc 1 93 13 view .LVU39
	.loc 1 94 13 view .LVU40
	.loc 1 95 13 view .LVU41
	.loc 1 96 13 view .LVU42
	.loc 1 92 35 is_stmt 0 view .LVU43
	addss	xmm9, xmm8
.LVL11:
	.loc 1 96 19 view .LVU44
	movss	xmm7, DWORD PTR [rcx+rax*4]
.LVL12:
	.loc 1 98 13 is_stmt 1 view .LVU45
	.loc 1 99 36 is_stmt 0 view .LVU46
	movss	xmm0, DWORD PTR -4[rcx+rax*4]
	.loc 1 93 35 view .LVU47
	addss	xmm6, xmm8
.LVL13:
	.loc 1 94 35 view .LVU48
	addss	xmm2, xmm8
.LVL14:
	.loc 1 95 35 view .LVU49
	addss	xmm1, xmm8
.LVL15:
	.loc 1 99 36 view .LVU50
	subss	xmm0, xmm7
	.loc 1 92 19 view .LVU51
	mulss	xmm9, xmm4
	.loc 1 93 19 view .LVU52
	mulss	xmm6, xmm4
	.loc 1 94 19 view .LVU53
	mulss	xmm2, xmm4
	.loc 1 95 19 view .LVU54
	mulss	xmm1, xmm4
	.loc 1 99 22 view .LVU55
	mulss	xmm0, xmm9
	.loc 1 100 36 view .LVU56
	movss	xmm9, DWORD PTR 4[rcx+rax*4]
	subss	xmm9, xmm7
	.loc 1 100 22 view .LVU57
	mulss	xmm6, xmm9
	.loc 1 99 17 view .LVU58
	addss	xmm0, xmm7
	.loc 1 100 17 view .LVU59
	addss	xmm0, xmm6
	.loc 1 101 44 view .LVU60
	movss	xmm6, DWORD PTR [r10+rax*4]
	subss	xmm6, xmm7
	.loc 1 101 22 view .LVU61
	mulss	xmm2, xmm6
	.loc 1 101 17 view .LVU62
	addss	xmm0, xmm2
	.loc 1 102 44 view .LVU63
	movss	xmm2, DWORD PTR [rbx+rax*4]
	subss	xmm2, xmm7
	.loc 1 102 22 view .LVU64
	mulss	xmm1, xmm2
	.loc 1 102 17 view .LVU65
	addss	xmm0, xmm1
	.loc 1 98 21 view .LVU66
	movss	DWORD PTR [r11+rax*4], xmm0
.LBE9:
	.loc 1 83 37 is_stmt 1 discriminator 1 view .LVU67
.LVL16:
	.loc 1 83 27 discriminator 2 view .LVU68
	add	rax, 1
.LVL17:
	.loc 1 83 27 is_stmt 0 discriminator 2 view .LVU69
	cmp	rax, rsi
	jne	.L8
.LBE11:
	.loc 1 82 33 is_stmt 1 discriminator 1 view .LVU70
	add	ebp, 1
.LVL18:
	.loc 1 82 23 discriminator 2 view .LVU71
	add	rcx, rdi
	add	r10, rdi
	add	rbx, rdi
	add	r11, rdi
	add	r9, rdi
	add	r8, rdi
	add	rdx, rdi
	cmp	r12d, ebp
	jne	.L9
.LVL19:
.L1:
	.loc 1 82 23 is_stmt 0 discriminator 2 view .LVU72
.LBE5:
	.loc 1 105 1 view .LVU73
	movaps	xmm6, XMMWORD PTR [rsp]
	movaps	xmm7, XMMWORD PTR 16[rsp]
	movaps	xmm8, XMMWORD PTR 32[rsp]
	movaps	xmm9, XMMWORD PTR 48[rsp]
	add	rsp, 64
	.cfi_restore 26
	.cfi_restore 25
	.cfi_restore 24
	.cfi_restore 23
	.cfi_def_cfa_offset 48
	pop	rbx
	.cfi_restore 3
	.cfi_def_cfa_offset 40
	pop	rsi
	.cfi_restore 4
	.cfi_def_cfa_offset 32
	pop	rdi
	.cfi_restore 5
	.cfi_def_cfa_offset 24
	pop	rbp
	.cfi_restore 6
	.cfi_def_cfa_offset 16
	pop	r12
	.cfi_restore 12
	.cfi_def_cfa_offset 8
.LVL20:
	.loc 1 105 1 view .LVU74
	ret
	.cfi_endproc
.LFE27:
	.seh_endproc
	.p2align 4
	.def	"total_heat";	.scl	3;	.type	32;	.endef
	.seh_proc	"total_heat"
"total_heat":
.LVL21:
.LFB28:
	.loc 1 109 49 is_stmt 1 view -0
	.cfi_startproc
	.loc 1 109 49 is_stmt 0 view .LVU76
	.seh_endprologue
	.loc 1 110 5 is_stmt 1 view .LVU77
	.loc 1 112 5 view .LVU78
.LBB12:
	.loc 1 112 10 view .LVU79
.LVL22:
	.loc 1 112 23 discriminator 2 view .LVU80
	.loc 1 112 27 is_stmt 0 discriminator 2 view .LVU81
	lea	r8d, -1[rdx]
.LBE12:
	.loc 1 109 49 view .LVU82
	mov	rax, rcx
.LBB16:
	.loc 1 112 23 discriminator 2 view .LVU83
	cmp	r8d, 1
	jle	.L22
.LBB13:
	.loc 1 114 44 view .LVU84
	mov	edx, edx
	.loc 1 114 44 view .LVU85
	mov	r11d, r8d
.LBE13:
.LBE16:
	.loc 1 110 12 view .LVU86
	pxor	xmm0, xmm0
.LBB17:
.LBB14:
	.loc 1 114 44 view .LVU87
	mov	r9d, 1
	lea	rcx, 0[0+rdx*4]
.LVL23:
	.loc 1 114 44 view .LVU88
	lea	r10, 4[rax+rcx]
.LVL24:
	.p2align 4
	.p2align 3
.L20:
	.loc 1 113 27 is_stmt 1 discriminator 2 view .LVU89
.LBE14:
.LBE17:
	.loc 1 109 49 is_stmt 0 view .LVU90
	mov	rdx, r10
.LBB18:
.LBB15:
	.loc 1 113 18 view .LVU91
	mov	eax, 1
.LVL25:
	.loc 1 113 18 view .LVU92
	.p2align 5
	.p2align 4
	.p2align 3
.L21:
.LVL26:
	.loc 1 114 13 is_stmt 1 view .LVU93
	.loc 1 114 22 is_stmt 0 view .LVU94
	pxor	xmm1, xmm1
	.loc 1 113 37 discriminator 1 view .LVU95
	add	eax, 1
.LVL27:
	.loc 1 114 22 view .LVU96
	cvtss2sd	xmm1, DWORD PTR [rdx]
	.loc 1 113 27 discriminator 2 view .LVU97
	add	rdx, rcx
	.loc 1 114 19 view .LVU98
	addsd	xmm0, xmm1
.LVL28:
	.loc 1 113 37 is_stmt 1 discriminator 1 view .LVU99
	.loc 1 113 27 discriminator 2 view .LVU100
	cmp	eax, r8d
	jne	.L21
.LBE15:
	.loc 1 112 33 discriminator 1 view .LVU101
.LVL29:
	.loc 1 112 23 discriminator 2 view .LVU102
	add	r9, 1
.LVL30:
	.loc 1 112 23 is_stmt 0 discriminator 2 view .LVU103
	add	r10, 4
	cmp	r9, r11
	jne	.L20
.LBE18:
	.loc 1 117 1 view .LVU104
	ret
.LVL31:
.L22:
	.loc 1 110 12 view .LVU105
	pxor	xmm0, xmm0
	.loc 1 116 5 is_stmt 1 view .LVU106
	.loc 1 117 1 is_stmt 0 view .LVU107
	ret
	.cfi_endproc
.LFE28:
	.seh_endproc
	.p2align 4
	.def	"max_temp";	.scl	3;	.type	32;	.endef
	.seh_proc	"max_temp"
"max_temp":
.LVL32:
.LFB29:
	.loc 1 121 46 is_stmt 1 view -0
	.cfi_startproc
	.loc 1 121 46 is_stmt 0 view .LVU109
	.seh_endprologue
	.loc 1 122 5 is_stmt 1 view .LVU110
	.loc 1 124 5 view .LVU111
.LBB19:
	.loc 1 124 10 view .LVU112
.LVL33:
	.loc 1 124 23 discriminator 2 view .LVU113
	.loc 1 124 27 is_stmt 0 discriminator 2 view .LVU114
	lea	r8d, -1[rdx]
.LBE19:
	.loc 1 121 46 view .LVU115
	mov	rax, rcx
.LBB26:
	.loc 1 124 23 discriminator 2 view .LVU116
	cmp	r8d, 1
	jle	.L28
.LBB20:
.LBB21:
	.loc 1 126 37 view .LVU117
	mov	edx, edx
	.loc 1 126 37 view .LVU118
	mov	r11d, r8d
.LBE21:
.LBE20:
.LBE26:
	.loc 1 122 11 view .LVU119
	pxor	xmm0, xmm0
.LBB27:
.LBB24:
.LBB22:
	.loc 1 126 37 view .LVU120
	mov	r9d, 1
	lea	rcx, 0[0+rdx*4]
.LVL34:
	.loc 1 126 37 view .LVU121
	lea	r10, 4[rax+rcx]
.LVL35:
	.p2align 4
	.p2align 3
.L26:
	.loc 1 126 37 view .LVU122
.LBE22:
	.loc 1 125 27 is_stmt 1 discriminator 2 view .LVU123
.LBE24:
.LBE27:
	.loc 1 121 46 is_stmt 0 view .LVU124
	mov	rdx, r10
.LBB28:
.LBB25:
	.loc 1 125 18 view .LVU125
	mov	eax, 1
.LVL36:
	.loc 1 125 18 view .LVU126
	.p2align 5
	.p2align 4
	.p2align 3
.L27:
.LVL37:
.LBB23:
	.loc 1 126 13 is_stmt 1 view .LVU127
	.loc 1 126 19 is_stmt 0 view .LVU128
	movss	xmm1, DWORD PTR [rdx]
.LVL38:
	.loc 1 127 13 is_stmt 1 view .LVU129
.LBE23:
	.loc 1 125 37 is_stmt 0 discriminator 1 view .LVU130
	add	eax, 1
.LVL39:
	.loc 1 125 27 discriminator 2 view .LVU131
	add	rdx, rcx
	maxss	xmm1, xmm0
.LVL40:
	.loc 1 125 27 discriminator 2 view .LVU132
	movaps	xmm0, xmm1
.LVL41:
	.loc 1 125 37 is_stmt 1 discriminator 1 view .LVU133
	.loc 1 125 27 discriminator 2 view .LVU134
	cmp	eax, r8d
	jne	.L27
.LBE25:
	.loc 1 124 33 discriminator 1 view .LVU135
.LVL42:
	.loc 1 124 23 discriminator 2 view .LVU136
	add	r9, 1
.LVL43:
	.loc 1 124 23 is_stmt 0 discriminator 2 view .LVU137
	add	r10, 4
	cmp	r9, r11
	jne	.L26
.LBE28:
	.loc 1 132 1 view .LVU138
	ret
.LVL44:
.L28:
	.loc 1 122 11 view .LVU139
	pxor	xmm0, xmm0
	.loc 1 131 5 is_stmt 1 view .LVU140
	.loc 1 132 1 is_stmt 0 view .LVU141
	ret
	.cfi_endproc
.LFE29:
	.seh_endproc
	.section .rdata,"dr"
	.align 8
.LC5:
	.ascii "usage: %s [--n N] [--steps S] [--out FILE]\12\0"
	.align 8
.LC6:
	.ascii "  --n N       \321\200\320\260\320\267\320\274\320\265\321\200 \321\201\320\265\321\202\320\272\320\270, %d..%d (\320\277\320\276 \321\203\320\274\320\276\320\273\321\207\320\260\320\275\320\270\321\216 512)\12\0"
	.align 8
.LC7:
	.ascii "  --steps S   \321\207\320\270\321\201\320\273\320\276 \321\210\320\260\320\263\320\276\320\262, %d..%d (\320\277\320\276 \321\203\320\274\320\276\320\273\321\207\320\260\320\275\320\270\321\216 100)\12\0"
	.align 8
.LC8:
	.ascii "  --out FILE  \320\267\320\260\320\277\320\270\321\201\320\260\321\202\321\214 \321\200\320\265\320\267\321\203\320\273\321\214\321\202\320\260\321\202 \320\262 \321\204\320\260\320\271\320\273\12\0"
	.align 8
.LC9:
	.ascii "  -h, --help  \320\277\320\276\320\272\320\260\320\267\320\260\321\202\321\214 \321\215\321\202\321\203 \321\201\320\277\321\200\320\260\320\262\320\272\321\203\12\0"
	.text
	.p2align 4
	.def	"usage";	.scl	3;	.type	32;	.endef
	.seh_proc	"usage"
"usage":
.LVL45:
.LFB32:
	.loc 1 177 46 is_stmt 1 view -0
	.cfi_startproc
	.loc 1 177 46 is_stmt 0 view .LVU143
	push	rbx
	.seh_pushreg	rbx
	.cfi_def_cfa_offset 16
	.cfi_offset 3, -16
	sub	rsp, 32
	.seh_stackalloc	32
	.cfi_def_cfa_offset 48
	.seh_endprologue
	.loc 1 178 5 is_stmt 1 view .LVU144
	.loc 1 177 46 is_stmt 0 view .LVU145
	mov	rbx, rcx
	mov	r8, rdx
	.loc 1 178 5 view .LVU146
	lea	rdx, .LC5[rip]
.LVL46:
	.loc 1 178 5 view .LVU147
	call	__mingw_fprintf
.LVL47:
	.loc 1 179 5 is_stmt 1 view .LVU148
	mov	rcx, rbx
	mov	r9d, 4096
	mov	r8d, 8
	lea	rdx, .LC6[rip]
	call	__mingw_fprintf
.LVL48:
	.loc 1 181 5 view .LVU149
	mov	rcx, rbx
	mov	r9d, 100000
	mov	r8d, 10
	lea	rdx, .LC7[rip]
	call	__mingw_fprintf
.LVL49:
	.loc 1 183 5 view .LVU150
	mov	r9, rbx
	mov	r8d, 62
	mov	edx, 1
	lea	rcx, .LC8[rip]
	call	"fwrite"
.LVL50:
	.loc 1 184 5 view .LVU151
	mov	r9, rbx
	mov	r8d, 53
	mov	edx, 1
	lea	rcx, .LC9[rip]
	.loc 1 185 1 is_stmt 0 view .LVU152
	add	rsp, 32
	.cfi_def_cfa_offset 16
	pop	rbx
	.cfi_restore 3
	.cfi_def_cfa_offset 8
.LVL51:
	.loc 1 184 5 view .LVU153
	jmp	"fwrite"
.LVL52:
	.loc 1 184 5 view .LVU154
	.cfi_endproc
.LFE32:
	.seh_endproc
	.p2align 4
	.def	"parse_int";	.scl	3;	.type	32;	.endef
	.seh_proc	"parse_int"
"parse_int":
.LVL53:
.LFB33:
	.loc 1 187 52 is_stmt 1 view -0
	.cfi_startproc
	.loc 1 187 52 is_stmt 0 view .LVU156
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
	.loc 1 188 5 is_stmt 1 view .LVU157
	.loc 1 189 5 is_stmt 0 view .LVU158
	mov	rdi, QWORD PTR __imp__errno[rip]
	.loc 1 188 11 view .LVU159
	mov	QWORD PTR 40[rsp], 0
	.loc 1 189 5 is_stmt 1 view .LVU160
	.loc 1 187 52 is_stmt 0 view .LVU161
	mov	rbx, rcx
	mov	rsi, rdx
	.loc 1 189 5 view .LVU162
	call	rdi
.LVL54:
	.loc 1 190 14 view .LVU163
	lea	rdx, 40[rsp]
	mov	r8d, 10
	mov	rcx, rbx
	.loc 1 189 11 discriminator 1 view .LVU164
	mov	DWORD PTR [rax], 0
	.loc 1 190 5 is_stmt 1 view .LVU165
	.loc 1 190 14 is_stmt 0 view .LVU166
	call	"strtol"
.LVL55:
	mov	ebp, eax
.LVL56:
	.loc 1 192 5 is_stmt 1 view .LVU167
	.loc 1 192 9 is_stmt 0 view .LVU168
	call	rdi
.LVL57:
	.loc 1 192 9 discriminator 1 view .LVU169
	mov	eax, DWORD PTR [rax]
	.loc 1 192 35 discriminator 1 view .LVU170
	test	eax, eax
	jne	.L34
	.loc 1 192 27 discriminator 2 view .LVU171
	mov	rdx, QWORD PTR 40[rsp]
	.loc 1 192 20 discriminator 2 view .LVU172
	cmp	rdx, rbx
	je	.L34
	.loc 1 192 35 discriminator 3 view .LVU173
	cmp	BYTE PTR [rdx], 0
	jne	.L34
	.loc 1 194 5 is_stmt 1 view .LVU174
	.loc 1 194 12 is_stmt 0 view .LVU175
	mov	DWORD PTR [rsi], ebp
	.loc 1 195 5 is_stmt 1 view .LVU176
.L31:
	.loc 1 196 1 is_stmt 0 view .LVU177
	add	rsp, 56
	.cfi_remember_state
	.cfi_def_cfa_offset 40
	pop	rbx
	.cfi_restore 3
	.cfi_def_cfa_offset 32
.LVL58:
	.loc 1 196 1 view .LVU178
	pop	rsi
	.cfi_restore 4
	.cfi_def_cfa_offset 24
.LVL59:
	.loc 1 196 1 view .LVU179
	pop	rdi
	.cfi_restore 5
	.cfi_def_cfa_offset 16
	pop	rbp
	.cfi_restore 6
	.cfi_def_cfa_offset 8
.LVL60:
	.loc 1 196 1 view .LVU180
	ret
.LVL61:
	.p2align 4,,10
	.p2align 3
.L34:
	.cfi_restore_state
	.loc 1 193 16 view .LVU181
	mov	eax, -1
	jmp	.L31
	.cfi_endproc
.LFE33:
	.seh_endproc
	.p2align 4
	.def	"temperature_hist";	.scl	3;	.type	32;	.endef
	.seh_proc	"temperature_hist"
"temperature_hist":
.LVL62:
.LFB30:
	.loc 1 136 64 is_stmt 1 view -0
	.cfi_startproc
	.loc 1 136 64 is_stmt 0 view .LVU183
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
	.loc 1 137 5 is_stmt 1 view .LVU184
	pxor	xmm0, xmm0
.LBB29:
	.loc 1 139 27 is_stmt 0 discriminator 2 view .LVU185
	lea	r10d, -1[rdx]
.LBE29:
	.loc 1 137 5 view .LVU186
	movups	XMMWORD PTR [r8], xmm0
	movups	XMMWORD PTR 16[r8], xmm0
	movups	XMMWORD PTR 32[r8], xmm0
	movups	XMMWORD PTR 48[r8], xmm0
	movups	XMMWORD PTR 64[r8], xmm0
	.loc 1 139 5 is_stmt 1 view .LVU187
.LBB37:
	.loc 1 139 10 view .LVU188
.LVL63:
	.loc 1 139 23 discriminator 2 view .LVU189
	cmp	r10d, 1
	jle	.L35
.LBB30:
.LBB31:
	.loc 1 141 37 is_stmt 0 view .LVU190
	mov	edx, edx
	.loc 1 141 37 view .LVU191
	movss	xmm1, DWORD PTR .LC10[rip]
	.loc 1 145 21 view .LVU192
	movss	xmm2, DWORD PTR .LC11[rip]
	mov	esi, r10d
	lea	r9, 0[0+rdx*4]
	.loc 1 146 21 view .LVU193
	movss	xmm3, DWORD PTR .LC12[rip]
	.loc 1 147 21 view .LVU194
	movss	xmm4, DWORD PTR .LC13[rip]
	.loc 1 141 37 view .LVU195
	mov	r11d, 1
	.loc 1 148 21 view .LVU196
	movss	xmm5, DWORD PTR .LC14[rip]
	lea	rbx, 4[rcx+r9]
.LVL64:
	.p2align 4
	.p2align 3
.L37:
	.loc 1 148 21 view .LVU197
.LBE31:
	.loc 1 140 27 is_stmt 1 discriminator 2 view .LVU198
.LBE30:
.LBE37:
	.loc 1 136 64 is_stmt 0 view .LVU199
	mov	rcx, rbx
.LBB38:
.LBB35:
	.loc 1 140 18 view .LVU200
	mov	edx, 1
.LVL65:
	.p2align 4
	.p2align 3
.L75:
.LBB32:
	.loc 1 141 13 is_stmt 1 view .LVU201
	.loc 1 141 19 is_stmt 0 view .LVU202
	movss	xmm0, DWORD PTR [rcx]
.LVL66:
	.loc 1 142 13 is_stmt 1 view .LVU203
	.loc 1 144 13 view .LVU204
	.loc 1 144 16 is_stmt 0 view .LVU205
	mov	rax, r8
	comiss	xmm1, xmm0
	ja	.L38
.LVL67:
	.loc 1 145 18 is_stmt 1 view .LVU206
	.loc 1 145 21 is_stmt 0 view .LVU207
	comiss	xmm2, xmm0
	.loc 1 165 17 view .LVU208
	lea	rax, 4[r8]
.LVL68:
	.loc 1 145 21 view .LVU209
	ja	.L38
	.loc 1 146 18 is_stmt 1 view .LVU210
	.loc 1 146 21 is_stmt 0 view .LVU211
	comiss	xmm3, xmm0
	.loc 1 165 17 view .LVU212
	lea	rax, 8[r8]
	.loc 1 146 21 view .LVU213
	ja	.L38
	.loc 1 147 18 is_stmt 1 view .LVU214
	.loc 1 147 21 is_stmt 0 view .LVU215
	comiss	xmm4, xmm0
	.loc 1 165 17 view .LVU216
	lea	rax, 12[r8]
	.loc 1 147 21 view .LVU217
	ja	.L38
	.loc 1 148 18 is_stmt 1 view .LVU218
	.loc 1 148 21 is_stmt 0 view .LVU219
	comiss	xmm5, xmm0
	.loc 1 165 17 view .LVU220
	lea	rax, 16[r8]
	.loc 1 148 21 view .LVU221
	ja	.L38
	.loc 1 149 18 is_stmt 1 view .LVU222
	.loc 1 149 21 is_stmt 0 view .LVU223
	movss	xmm6, DWORD PTR .LC15[rip]
	.loc 1 165 17 view .LVU224
	lea	rax, 20[r8]
	.loc 1 149 21 view .LVU225
	comiss	xmm6, xmm0
	ja	.L38
	.loc 1 150 18 is_stmt 1 view .LVU226
	.loc 1 150 21 is_stmt 0 view .LVU227
	movss	xmm6, DWORD PTR .LC16[rip]
	.loc 1 165 17 view .LVU228
	lea	rax, 24[r8]
	.loc 1 150 21 view .LVU229
	comiss	xmm6, xmm0
	ja	.L38
	.loc 1 151 18 is_stmt 1 view .LVU230
	.loc 1 151 21 is_stmt 0 view .LVU231
	movss	xmm6, DWORD PTR .LC17[rip]
	.loc 1 165 17 view .LVU232
	lea	rax, 28[r8]
	.loc 1 151 21 view .LVU233
	comiss	xmm6, xmm0
	jbe	.L96
	.p2align 4
	.p2align 3
.L38:
	.loc 1 165 13 is_stmt 1 view .LVU234
.LBE32:
	.loc 1 140 37 is_stmt 0 discriminator 1 view .LVU235
	add	edx, 1
.LVL69:
.LBB33:
	.loc 1 165 20 view .LVU236
	add	DWORD PTR [rax], 1
.LBE33:
	.loc 1 140 37 is_stmt 1 discriminator 1 view .LVU237
.LVL70:
	.loc 1 140 27 discriminator 2 view .LVU238
	add	rcx, r9
	cmp	edx, r10d
	jne	.L75
.LBE35:
	.loc 1 139 33 discriminator 1 view .LVU239
.LVL71:
	.loc 1 139 23 discriminator 2 view .LVU240
	add	r11, 1
.LVL72:
	.loc 1 139 23 is_stmt 0 discriminator 2 view .LVU241
	add	rbx, 4
	cmp	rsi, r11
	jne	.L37
.LVL73:
.L35:
	.loc 1 139 23 discriminator 2 view .LVU242
.LBE38:
	.loc 1 168 1 view .LVU243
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
.LVL74:
.L96:
	.cfi_restore_state
.LBB39:
.LBB36:
.LBB34:
	.loc 1 152 18 is_stmt 1 view .LVU244
	.loc 1 152 21 is_stmt 0 view .LVU245
	movss	xmm6, DWORD PTR .LC18[rip]
	.loc 1 165 17 view .LVU246
	lea	rax, 32[r8]
	.loc 1 152 21 view .LVU247
	comiss	xmm6, xmm0
	ja	.L38
	.loc 1 153 18 is_stmt 1 view .LVU248
	.loc 1 153 21 is_stmt 0 view .LVU249
	movss	xmm6, DWORD PTR .LC19[rip]
	.loc 1 165 17 view .LVU250
	lea	rax, 36[r8]
	.loc 1 153 21 view .LVU251
	comiss	xmm6, xmm0
	ja	.L38
	.loc 1 154 18 is_stmt 1 view .LVU252
	.loc 1 154 21 is_stmt 0 view .LVU253
	movss	xmm6, DWORD PTR .LC20[rip]
	.loc 1 165 17 view .LVU254
	lea	rax, 40[r8]
	.loc 1 154 21 view .LVU255
	comiss	xmm6, xmm0
	ja	.L38
	.loc 1 155 18 is_stmt 1 view .LVU256
	.loc 1 155 21 is_stmt 0 view .LVU257
	movss	xmm6, DWORD PTR .LC21[rip]
	.loc 1 165 17 view .LVU258
	lea	rax, 44[r8]
	.loc 1 155 21 view .LVU259
	comiss	xmm6, xmm0
	ja	.L38
	.loc 1 156 18 is_stmt 1 view .LVU260
	.loc 1 156 21 is_stmt 0 view .LVU261
	movss	xmm6, DWORD PTR .LC22[rip]
	.loc 1 165 17 view .LVU262
	lea	rax, 48[r8]
	.loc 1 156 21 view .LVU263
	comiss	xmm6, xmm0
	ja	.L38
	.loc 1 157 18 is_stmt 1 view .LVU264
	.loc 1 157 21 is_stmt 0 view .LVU265
	movss	xmm6, DWORD PTR .LC23[rip]
	.loc 1 165 17 view .LVU266
	lea	rax, 52[r8]
	.loc 1 157 21 view .LVU267
	comiss	xmm6, xmm0
	ja	.L38
	.loc 1 158 18 is_stmt 1 view .LVU268
	.loc 1 158 21 is_stmt 0 view .LVU269
	movss	xmm6, DWORD PTR .LC24[rip]
	.loc 1 165 17 view .LVU270
	lea	rax, 56[r8]
	.loc 1 158 21 view .LVU271
	comiss	xmm6, xmm0
	ja	.L38
	.loc 1 159 18 is_stmt 1 view .LVU272
	.loc 1 159 21 is_stmt 0 view .LVU273
	movss	xmm6, DWORD PTR .LC25[rip]
	.loc 1 165 17 view .LVU274
	lea	rax, 60[r8]
	.loc 1 159 21 view .LVU275
	comiss	xmm6, xmm0
	ja	.L38
	.loc 1 160 18 is_stmt 1 view .LVU276
	.loc 1 160 21 is_stmt 0 view .LVU277
	movss	xmm6, DWORD PTR .LC26[rip]
	.loc 1 165 17 view .LVU278
	lea	rax, 64[r8]
	.loc 1 160 21 view .LVU279
	comiss	xmm6, xmm0
	ja	.L38
	.loc 1 161 18 is_stmt 1 view .LVU280
	.loc 1 161 21 is_stmt 0 view .LVU281
	movss	xmm6, DWORD PTR .LC27[rip]
	.loc 1 165 17 view .LVU282
	lea	rax, 68[r8]
	.loc 1 161 21 view .LVU283
	comiss	xmm6, xmm0
	ja	.L38
	.loc 1 162 18 is_stmt 1 view .LVU284
	.loc 1 165 17 is_stmt 0 view .LVU285
	movss	xmm6, DWORD PTR .LC28[rip]
	lea	rdi, 76[r8]
	lea	rax, 72[r8]
	comiss	xmm6, xmm0
	cmovbe	rax, rdi
	jmp	.L38
.LBE34:
.LBE36:
.LBE39:
	.cfi_endproc
.LFE30:
	.seh_endproc
	.section .rdata,"dr"
.LC31:
	.ascii "--n\0"
.LC32:
	.ascii "--steps\0"
.LC33:
	.ascii "--out\0"
.LC34:
	.ascii "-h\0"
.LC35:
	.ascii "--help\0"
	.align 8
.LC36:
	.ascii "\320\275\320\265 \321\205\320\262\320\260\321\202\320\270\320\273\320\276 \320\277\320\260\320\274\321\217\321\202\320\270 \320\275\320\260 \321\201\320\265\321\202\320\272\321\203 %d x %d\12\0"
.LC40:
	.ascii "w\0"
	.align 8
.LC41:
	.ascii "\320\275\320\265 \321\203\320\264\320\260\320\273\320\276\321\201\321\214 \320\276\321\202\320\272\321\200\321\213\321\202\321\214 %s: %s\12\0"
.LC42:
	.ascii "n=%d steps=%d seed=%u\12\0"
	.align 8
.LC43:
	.ascii "# step total_heat max_temp hist0..hist19\12\0"
.LC44:
	.ascii "%d %.6f %.6f\0"
.LC45:
	.ascii " %d\0"
	.section	.text.startup,"x"
	.p2align 4
	.globl	"main"
	.def	"main";	.scl	2;	.type	32;	.endef
	.seh_proc	"main"
"main":
.LVL75:
.LFB35:
	.loc 1 225 33 is_stmt 1 view -0
	.cfi_startproc
	.loc 1 225 33 is_stmt 0 view .LVU287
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
	.loc 1 225 33 view .LVU288
	mov	r13d, ecx
	mov	r12, rdx
	call	"__main"
.LVL76:
	.loc 1 226 5 is_stmt 1 view .LVU289
	.loc 1 226 9 is_stmt 0 view .LVU290
	mov	DWORD PTR 88[rsp], 512
	.loc 1 227 5 is_stmt 1 view .LVU291
	.loc 1 227 9 is_stmt 0 view .LVU292
	mov	DWORD PTR 92[rsp], 100
	.loc 1 228 5 is_stmt 1 view .LVU293
.LVL77:
	.loc 1 230 5 view .LVU294
.LBB58:
.LBI58:
	.loc 1 199 12 view .LVU295
.LBB59:
	.loc 1 201 5 view .LVU296
.LBB60:
	.loc 1 201 10 view .LVU297
	.loc 1 201 23 discriminator 2 view .LVU298
	cmp	r13d, 1
	jle	.L98
	lea	r14d, -2[r13]
	lea	rsi, 8[r12]
	mov	ebx, 2
.LBE60:
.LBE59:
.LBE58:
	.loc 1 228 17 is_stmt 0 view .LVU299
	xor	edi, edi
	and	r14d, -2
	add	r14d, 4
	jmp	.L107
.LVL78:
	.p2align 4,,10
	.p2align 3
.L144:
.LBB69:
.LBB64:
.LBB61:
	.loc 1 203 13 is_stmt 1 view .LVU300
	.loc 1 203 16 is_stmt 0 view .LVU301
	cmp	r13d, ebx
	je	.L100
	.loc 1 203 46 discriminator 1 view .LVU302
	mov	eax, ebx
	.loc 1 203 32 discriminator 1 view .LVU303
	lea	rdx, 88[rsp]
.LVL79:
	.loc 1 203 32 discriminator 1 view .LVU304
	mov	rcx, QWORD PTR [r12+rax*8]
	call	"parse_int"
.LVL80:
	.loc 1 203 29 discriminator 2 view .LVU305
	test	eax, eax
	jne	.L100
.L104:
	.loc 1 201 32 is_stmt 1 discriminator 1 view .LVU306
.LVL81:
	.loc 1 201 23 discriminator 2 view .LVU307
	add	ebx, 2
.LVL82:
	.loc 1 201 23 is_stmt 0 discriminator 2 view .LVU308
	add	rsi, 16
	cmp	ebx, r14d
	je	.L143
.LVL83:
.L107:
	.loc 1 202 9 is_stmt 1 view .LVU309
	.loc 1 202 14 is_stmt 0 view .LVU310
	mov	rbp, QWORD PTR [rsi]
	lea	rdx, .LC31[rip]
	mov	rcx, rbp
	call	"strcmp"
.LVL84:
	.loc 1 202 12 discriminator 1 view .LVU311
	test	eax, eax
	je	.L144
	.loc 1 205 16 is_stmt 1 view .LVU312
	.loc 1 205 21 is_stmt 0 view .LVU313
	lea	rdx, .LC32[rip]
	mov	rcx, rbp
	call	"strcmp"
.LVL85:
	.loc 1 205 19 discriminator 1 view .LVU314
	test	eax, eax
	jne	.L102
	.loc 1 206 13 is_stmt 1 view .LVU315
.LVL86:
	.loc 1 206 16 is_stmt 0 view .LVU316
	cmp	r13d, ebx
	je	.L100
	.loc 1 206 46 discriminator 1 view .LVU317
	mov	eax, ebx
	.loc 1 206 32 discriminator 1 view .LVU318
	lea	rdx, 92[rsp]
.LVL87:
	.loc 1 206 32 discriminator 1 view .LVU319
	mov	rcx, QWORD PTR [r12+rax*8]
	call	"parse_int"
.LVL88:
	.loc 1 206 29 discriminator 2 view .LVU320
	test	eax, eax
	je	.L104
.LVL89:
	.p2align 4
	.p2align 3
.L100:
	.loc 1 206 29 discriminator 2 view .LVU321
.LBE61:
.LBE64:
.LBE69:
	.loc 1 233 5 is_stmt 1 view .LVU322
	.loc 1 234 9 view .LVU323
	mov	rbx, QWORD PTR [r12]
	mov	ecx, 2
	call	[QWORD PTR __imp___acrt_iob_func[rip]]
.LVL90:
	.loc 1 234 9 is_stmt 0 discriminator 1 view .LVU324
	mov	rcx, rax
	mov	rdx, rbx
	call	"usage"
.LVL91:
	.loc 1 235 9 is_stmt 1 view .LVU325
	.loc 1 235 16 is_stmt 0 view .LVU326
	mov	eax, 2
.LVL92:
.L97:
	.loc 1 292 1 view .LVU327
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
.LVL93:
	.p2align 4,,10
	.p2align 3
.L102:
	.cfi_restore_state
.LBB70:
.LBB65:
.LBB62:
	.loc 1 208 16 is_stmt 1 view .LVU328
	.loc 1 208 21 is_stmt 0 view .LVU329
	lea	rdx, .LC33[rip]
	mov	rcx, rbp
	call	"strcmp"
.LVL94:
	.loc 1 208 19 discriminator 1 view .LVU330
	test	eax, eax
	jne	.L103
	.loc 1 209 13 is_stmt 1 view .LVU331
.LVL95:
	.loc 1 209 16 is_stmt 0 view .LVU332
	cmp	r13d, ebx
	je	.L100
	.loc 1 211 13 is_stmt 1 view .LVU333
	.loc 1 211 29 is_stmt 0 view .LVU334
	mov	eax, ebx
	.loc 1 201 23 discriminator 2 view .LVU335
	add	ebx, 2
.LVL96:
	.loc 1 201 23 discriminator 2 view .LVU336
	add	rsi, 16
	.loc 1 211 29 view .LVU337
	mov	rdi, QWORD PTR [r12+rax*8]
.LVL97:
	.loc 1 201 32 is_stmt 1 discriminator 1 view .LVU338
	.loc 1 201 23 discriminator 2 view .LVU339
	cmp	ebx, r14d
	jne	.L107
.L143:
	.loc 1 201 23 is_stmt 0 discriminator 2 view .LVU340
.LBE62:
	.loc 1 220 5 is_stmt 1 view .LVU341
	.loc 1 220 9 is_stmt 0 view .LVU342
	mov	r13d, DWORD PTR 88[rsp]
.LVL98:
	.loc 1 220 20 view .LVU343
	lea	eax, -8[r13]
	.loc 1 220 8 view .LVU344
	cmp	eax, 4088
	ja	.L100
	.loc 1 220 37 discriminator 1 view .LVU345
	mov	r14d, DWORD PTR 92[rsp]
	.loc 1 220 56 discriminator 2 view .LVU346
	lea	eax, -10[r14]
	mov	DWORD PTR 72[rsp], r14d
	cmp	eax, 99990
	ja	.L100
.L108:
.LVL99:
	.loc 1 220 56 discriminator 2 view .LVU347
.LBE65:
.LBE70:
	.loc 1 231 5 is_stmt 1 view .LVU348
	.loc 1 238 5 view .LVU349
	.loc 1 238 20 is_stmt 0 view .LVU350
	mov	ebx, r13d
	.loc 1 239 18 view .LVU351
	mov	edx, 4
	.loc 1 238 12 view .LVU352
	mov	rsi, rbx
	imul	rsi, rbx
.LVL100:
	.loc 1 239 5 is_stmt 1 view .LVU353
	.loc 1 239 18 is_stmt 0 view .LVU354
	mov	rcx, rsi
	call	"calloc"
.LVL101:
	.loc 1 240 19 view .LVU355
	mov	edx, 4
	mov	rcx, rsi
	.loc 1 241 31 view .LVU356
	sal	rsi, 2
.LVL102:
	.loc 1 239 18 view .LVU357
	mov	r12, rax
.LVL103:
	.loc 1 240 5 is_stmt 1 view .LVU358
	.loc 1 240 19 is_stmt 0 view .LVU359
	call	"calloc"
.LVL104:
	.loc 1 241 18 view .LVU360
	mov	rcx, rsi
	.loc 1 240 19 view .LVU361
	mov	rbp, rax
.LVL105:
	.loc 1 241 5 is_stmt 1 view .LVU362
	.loc 1 241 18 is_stmt 0 view .LVU363
	call	"malloc"
.LVL106:
	.loc 1 242 9 view .LVU364
	test	r12, r12
	.loc 1 241 18 view .LVU365
	mov	r15, rax
.LVL107:
	.loc 1 242 5 is_stmt 1 view .LVU366
	.loc 1 242 9 is_stmt 0 view .LVU367
	sete	al
.LVL108:
	.loc 1 242 17 view .LVU368
	test	rbp, rbp
	sete	dl
	.loc 1 242 23 discriminator 1 view .LVU369
	or	al, dl
	jne	.L126
	test	r15, r15
	je	.L126
	mov	rcx, r15
	lea	r8, [r15+rsi]
.LBB71:
.LBB72:
	.loc 1 65 14 view .LVU370
	mov	edx, 12345
	.loc 1 65 14 view .LVU371
	.p2align 6
	.p2align 4
	.p2align 3
.L113:
.LVL109:
.LBB73:
	.loc 1 67 9 is_stmt 1 view .LVU372
.LBB74:
.LBI74:
	.loc 1 55 17 view .LVU373
.LBB75:
	.loc 1 56 5 view .LVU374
	.loc 1 57 5 view .LVU375
	.loc 1 57 12 is_stmt 0 view .LVU376
	mov	eax, edx
.LBE75:
.LBE74:
	.loc 1 66 26 discriminator 2 view .LVU377
	add	rcx, 4
.LBB77:
.LBB76:
	.loc 1 57 12 view .LVU378
	sal	eax, 13
	.loc 1 57 7 view .LVU379
	xor	eax, edx
.LVL110:
	.loc 1 58 5 is_stmt 1 view .LVU380
	.loc 1 58 12 is_stmt 0 view .LVU381
	mov	edx, eax
.LVL111:
	.loc 1 58 12 view .LVU382
	shr	edx, 17
	.loc 1 58 7 view .LVU383
	xor	eax, edx
.LVL112:
	.loc 1 59 5 is_stmt 1 view .LVU384
	.loc 1 59 12 is_stmt 0 view .LVU385
	mov	edx, eax
	sal	edx, 5
	.loc 1 59 7 view .LVU386
	xor	edx, eax
	.loc 1 60 5 is_stmt 1 view .LVU387
.LVL113:
	.loc 1 61 5 view .LVU388
	.loc 1 61 5 is_stmt 0 view .LVU389
.LBE76:
.LBE77:
	.loc 1 67 20 discriminator 1 view .LVU390
	and	eax, 1
	mov	DWORD PTR -4[rcx], eax
	.loc 1 66 36 is_stmt 1 discriminator 1 view .LVU391
	.loc 1 66 26 discriminator 2 view .LVU392
	cmp	rcx, r8
	jne	.L113
.LVL114:
	.loc 1 66 26 is_stmt 0 discriminator 2 view .LVU393
.LBE73:
.LBE72:
.LBE71:
.LBB79:
.LBB80:
	.loc 1 71 23 is_stmt 1 discriminator 2 view .LVU394
	.loc 1 71 27 is_stmt 0 discriminator 2 view .LVU395
	lea	edx, -1[r13]
.LBB81:
	.loc 1 74 47 view .LVU396
	pxor	xmm6, xmm6
	lea	esi, -2[r13]
	mov	QWORD PTR 56[rsp], rbp
	cvtsi2ss	xmm6, edx
	mov	r11d, esi
	movd	xmm7, edx
	mov	QWORD PTR 64[rsp], rdi
	shr	r11d, 2
	pshufd	xmm4, xmm7, 0
	lea	r10, 0[0+rbx*4]
	movss	xmm5, DWORD PTR .LC37[rip]
	mov	ebx, r11d
.LVL115:
	.loc 1 74 47 view .LVU397
	sal	r11d, 2
	lea	rcx, [r10+r12]
	movdqa	xmm8, XMMWORD PTR .LC30[rip]
	.loc 1 72 27 discriminator 66562 view .LVU398
	movdqa	xmm2, XMMWORD PTR .LC39[rip]
	lea	r8, 4[r12+r10]
.LVL116:
	.loc 1 72 27 is_stmt 1 discriminator 2 view .LVU399
	.loc 1 74 47 is_stmt 0 view .LVU400
	mov	r9d, 1
	movss	xmm7, DWORD PTR .LC37[rip]
	movaps	xmm3, xmm6
	sal	rbx, 4
	lea	edi, 1[r11]
	shufps	xmm5, xmm5, 0
	shufps	xmm3, xmm3, 0
.LVL117:
	.p2align 4
	.p2align 3
.L114:
	.loc 1 74 47 view .LVU401
	lea	rbp, [rbx+r8]
.LBE81:
.LBE80:
.LBE79:
.LBB84:
.LBB78:
	.loc 1 65 14 view .LVU402
	mov	rax, r8
	movdqa	xmm1, xmm8
	.p2align 6
	.p2align 4
	.p2align 3
.L117:
.LBE78:
.LBE84:
.LBB85:
.LBB83:
.LBB82:
	.loc 1 73 13 is_stmt 1 view .LVU403
	.loc 1 74 40 is_stmt 0 discriminator 66560 view .LVU404
	movdqa	xmm0, xmm4
	add	rax, 16
	psubd	xmm0, xmm1
	.loc 1 72 27 discriminator 66562 view .LVU405
	paddd	xmm1, xmm2
	.loc 1 74 26 discriminator 66560 view .LVU406
	cvtdq2ps	xmm0, xmm0
	.loc 1 74 24 discriminator 66560 view .LVU407
	mulps	xmm0, xmm5
	.loc 1 74 45 discriminator 66560 view .LVU408
	divps	xmm0, xmm3
	.loc 1 73 50 discriminator 66560 view .LVU409
	movups	XMMWORD PTR -16[rax], xmm0
	.loc 1 72 37 is_stmt 1 discriminator 1 view .LVU410
	.loc 1 72 27 discriminator 2 view .LVU411
	cmp	rax, rbp
	jne	.L117
	cmp	r11d, esi
	je	.L115
	mov	eax, edi
.L116:
.LVL118:
	.loc 1 73 13 view .LVU412
	.loc 1 74 40 is_stmt 0 discriminator 32768 view .LVU413
	mov	ebp, edx
	.loc 1 74 26 discriminator 32768 view .LVU414
	pxor	xmm0, xmm0
	.loc 1 74 40 discriminator 32768 view .LVU415
	sub	ebp, eax
	.loc 1 74 26 discriminator 32768 view .LVU416
	cvtsi2ss	xmm0, ebp
	.loc 1 74 24 discriminator 32768 view .LVU417
	mulss	xmm0, xmm7
	.loc 1 74 45 discriminator 32768 view .LVU418
	divss	xmm0, xmm6
	.loc 1 73 50 discriminator 32768 view .LVU419
	movss	DWORD PTR [rcx+rax*4], xmm0
	.loc 1 72 37 is_stmt 1 discriminator 1 view .LVU420
.LVL119:
	.loc 1 72 27 discriminator 2 view .LVU421
	.loc 1 72 27 is_stmt 0 discriminator 32770 view .LVU422
	add	rax, 1
.LVL120:
	.loc 1 72 27 discriminator 32770 view .LVU423
	cmp	edx, eax
	jg	.L116
.LVL121:
.L115:
	.loc 1 72 27 discriminator 32770 view .LVU424
.LBE82:
	.loc 1 71 33 is_stmt 1 discriminator 1 view .LVU425
	add	r9d, 1
.LVL122:
	.loc 1 71 23 discriminator 2 view .LVU426
	add	rcx, r10
	add	r8, r10
	cmp	r9d, edx
	jl	.L114
.LBE83:
.LBE85:
	.loc 1 253 17 is_stmt 0 view .LVU427
	mov	rdi, QWORD PTR 64[rsp]
.LVL123:
	.loc 1 253 5 is_stmt 1 view .LVU428
	.loc 1 253 17 is_stmt 0 view .LVU429
	mov	rbp, QWORD PTR 56[rsp]
	mov	ecx, 1
	mov	rsi, QWORD PTR __imp___acrt_iob_func[rip]
	call	rsi
.LVL124:
	mov	rbx, rax
.LVL125:
	.loc 1 254 5 is_stmt 1 view .LVU430
	.loc 1 254 8 is_stmt 0 view .LVU431
	test	rdi, rdi
	je	.L120
	.loc 1 255 9 is_stmt 1 view .LVU432
	.loc 1 255 15 is_stmt 0 view .LVU433
	lea	rdx, .LC40[rip]
	mov	rcx, rdi
	call	"fopen"
.LVL126:
	.loc 1 255 15 view .LVU434
	mov	rbx, rax
.LVL127:
	.loc 1 256 9 is_stmt 1 view .LVU435
	.loc 1 256 12 is_stmt 0 view .LVU436
	test	rax, rax
	je	.L145
.L120:
	.loc 1 266 5 is_stmt 1 view .LVU437
	mov	r9d, r14d
	mov	r8d, r13d
	lea	rdx, .LC42[rip]
	mov	rcx, rbx
	mov	DWORD PTR 32[rsp], 12345
.LBB86:
	.loc 1 270 14 is_stmt 0 view .LVU438
	mov	edi, 1
.LBE86:
	.loc 1 266 5 view .LVU439
	call	__mingw_fprintf
.LVL128:
	.loc 1 267 5 is_stmt 1 view .LVU440
	mov	r9, rbx
	mov	r8d, 41
	mov	edx, 1
	lea	rcx, .LC43[rip]
	call	"fwrite"
.LVL129:
	.loc 1 269 5 view .LVU441
	.loc 1 270 5 view .LVU442
.LBB94:
	.loc 1 270 10 view .LVU443
	.loc 1 270 23 discriminator 2 view .LVU444
	mov	eax, DWORD PTR 72[rsp]
	mov	QWORD PTR 72[rsp], rsi
	add	eax, 1
	mov	DWORD PTR 56[rsp], eax
	jmp	.L123
.LVL130:
	.p2align 4,,10
	.p2align 3
.L121:
	.loc 1 270 34 discriminator 1 view .LVU445
	add	edi, 1
.LVL131:
	.loc 1 270 23 discriminator 2 view .LVU446
	cmp	edi, DWORD PTR 56[rsp]
	je	.L146
.L125:
	.loc 1 270 23 is_stmt 0 discriminator 2 view .LVU447
	mov	rax, r12
	mov	r12, rbp
.LVL132:
	.loc 1 270 23 discriminator 2 view .LVU448
	mov	rbp, rax
.LVL133:
.L123:
.LBB87:
	.loc 1 271 9 is_stmt 1 view .LVU449
	mov	r9d, r13d
	mov	r8, r15
	mov	rdx, rbp
	mov	rcx, r12
	call	"step"
.LVL134:
	.loc 1 273 9 view .LVU450
	.loc 1 274 9 view .LVU451
	.loc 1 275 9 view .LVU452
	.loc 1 277 9 view .LVU453
	.loc 1 271 9 is_stmt 0 view .LVU454
	imul	eax, edi, -858993459
	ror	eax
	.loc 1 277 12 view .LVU455
	cmp	eax, 429496729
	ja	.L121
	.loc 1 278 13 is_stmt 1 view .LVU456
	.loc 1 278 24 is_stmt 0 view .LVU457
	mov	edx, r13d
	mov	rcx, rbp
	lea	r14, 108[rsp]
	call	"total_heat"
.LVL135:
	.loc 1 279 23 view .LVU458
	mov	edx, r13d
	mov	rcx, rbp
	lea	rsi, 188[rsp]
	.loc 1 278 24 view .LVU459
	movsd	QWORD PTR 64[rsp], xmm0
	.loc 1 279 13 is_stmt 1 view .LVU460
	.loc 1 279 23 is_stmt 0 view .LVU461
	call	"max_temp"
.LVL136:
	.loc 1 280 13 view .LVU462
	lea	r8, 108[rsp]
	mov	edx, r13d
	mov	rcx, rbp
	.loc 1 279 23 view .LVU463
	movaps	xmm6, xmm0
	.loc 1 279 21 discriminator 1 view .LVU464
	movss	DWORD PTR 104[rsp], xmm0
	.loc 1 280 13 is_stmt 1 view .LVU465
	call	"temperature_hist"
.LVL137:
	.loc 1 281 13 view .LVU466
.LBB88:
.LBI88:
	.loc 1 170 13 view .LVU467
.LBB89:
	.loc 1 171 5 view .LVU468
	mov	r9, QWORD PTR 64[rsp]
	mov	r8d, edi
	mov	rcx, rbx
	lea	rdx, .LC44[rip]
	cvtss2sd	xmm6, xmm6
	movsd	QWORD PTR 32[rsp], xmm6
	movq	xmm3, r9
	call	__mingw_fprintf
.LVL138:
	.loc 1 172 5 view .LVU469
.LBB90:
	.loc 1 172 10 view .LVU470
	.loc 1 172 23 discriminator 2 view .LVU471
	.p2align 4
	.p2align 3
.L122:
	.loc 1 173 9 view .LVU472
	mov	r8d, DWORD PTR [r14]
	lea	rdx, .LC45[rip]
	mov	rcx, rbx
	.loc 1 172 23 is_stmt 0 discriminator 2 view .LVU473
	add	r14, 4
.LVL139:
	.loc 1 173 9 view .LVU474
	call	__mingw_fprintf
.LVL140:
	.loc 1 172 37 is_stmt 1 discriminator 1 view .LVU475
	.loc 1 172 23 discriminator 2 view .LVU476
	cmp	rsi, r14
	jne	.L122
.LBE90:
	.loc 1 174 5 view .LVU477
	mov	rdx, rbx
	mov	ecx, 10
.LBE89:
.LBE88:
.LBE87:
	.loc 1 270 34 is_stmt 0 discriminator 1 view .LVU478
	add	edi, 1
.LVL141:
.LBB93:
.LBB92:
.LBB91:
	.loc 1 174 5 view .LVU479
	call	"fputc"
.LVL142:
	.loc 1 174 5 view .LVU480
.LBE91:
.LBE92:
.LBE93:
	.loc 1 270 34 is_stmt 1 discriminator 1 view .LVU481
	.loc 1 270 23 discriminator 2 view .LVU482
	cmp	edi, DWORD PTR 56[rsp]
	jne	.L125
.L146:
	.loc 1 270 23 is_stmt 0 discriminator 2 view .LVU483
.LBE94:
	.loc 1 285 5 is_stmt 1 view .LVU484
	.loc 1 285 16 is_stmt 0 view .LVU485
	mov	ecx, 1
	call	[QWORD PTR 72[rsp]]
.LVL143:
	.loc 1 285 8 discriminator 1 view .LVU486
	cmp	rax, rbx
	je	.L124
	.loc 1 286 9 is_stmt 1 view .LVU487
	mov	rcx, rbx
	call	"fclose"
.LVL144:
.L124:
	.loc 1 288 5 view .LVU488
	mov	rcx, rbp
	call	"free"
.LVL145:
	.loc 1 289 5 view .LVU489
	mov	rcx, r12
	call	"free"
.LVL146:
	.loc 1 290 5 view .LVU490
	mov	rcx, r15
	call	"free"
.LVL147:
	.loc 1 291 5 view .LVU491
	.loc 1 232 16 is_stmt 0 view .LVU492
	xor	eax, eax
	jmp	.L97
.LVL148:
.L103:
.LBB95:
.LBB66:
.LBB63:
	.loc 1 212 16 is_stmt 1 view .LVU493
	.loc 1 212 21 is_stmt 0 view .LVU494
	lea	rdx, .LC34[rip]
	mov	rcx, rbp
	call	"strcmp"
.LVL149:
	.loc 1 212 19 discriminator 1 view .LVU495
	test	eax, eax
	je	.L105
	.loc 1 212 47 discriminator 2 view .LVU496
	lea	rdx, .LC35[rip]
	mov	rcx, rbp
	call	"strcmp"
.LVL150:
	.loc 1 212 43 discriminator 3 view .LVU497
	test	eax, eax
	jne	.L100
.L105:
	.loc 1 213 13 is_stmt 1 view .LVU498
	mov	rbx, QWORD PTR [r12]
.LVL151:
	.loc 1 213 13 is_stmt 0 view .LVU499
	mov	ecx, 1
	call	[QWORD PTR __imp___acrt_iob_func[rip]]
.LVL152:
	.loc 1 213 13 discriminator 1 view .LVU500
	mov	rcx, rax
	mov	rdx, rbx
	call	"usage"
.LVL153:
	.loc 1 214 13 is_stmt 1 view .LVU501
	.loc 1 214 13 is_stmt 0 view .LVU502
.LBE63:
.LBE66:
.LBE95:
	.loc 1 231 5 is_stmt 1 view .LVU503
	.loc 1 232 16 is_stmt 0 view .LVU504
	xor	eax, eax
	jmp	.L97
.LVL154:
.L145:
	.loc 1 257 13 is_stmt 1 view .LVU505
	.loc 1 258 30 is_stmt 0 view .LVU506
	call	[QWORD PTR __imp__errno[rip]]
.LVL155:
	.loc 1 257 13 discriminator 1 view .LVU507
	mov	ecx, DWORD PTR [rax]
	call	[QWORD PTR __imp_strerror[rip]]
.LVL156:
	.loc 1 257 13 discriminator 2 view .LVU508
	mov	ecx, 2
	.loc 1 257 13 discriminator 1 view .LVU509
	mov	rbx, rax
.LVL157:
	.loc 1 257 13 discriminator 2 view .LVU510
	call	rsi
.LVL158:
	.loc 1 257 13 discriminator 3 view .LVU511
	mov	r9, rbx
	mov	r8, rdi
	lea	rdx, .LC41[rip]
	mov	rcx, rax
	call	__mingw_fprintf
.LVL159:
.L142:
	.loc 1 259 13 is_stmt 1 view .LVU512
	mov	rcx, r12
	call	"free"
.LVL160:
	.loc 1 260 13 view .LVU513
	mov	rcx, rbp
	call	"free"
.LVL161:
	.loc 1 261 13 view .LVU514
	mov	rcx, r15
	call	"free"
.LVL162:
	.loc 1 262 13 view .LVU515
	.loc 1 247 16 is_stmt 0 view .LVU516
	mov	eax, 1
	jmp	.L97
.LVL163:
.L98:
.LBB96:
.LBB67:
	.loc 1 220 56 discriminator 2 view .LVU517
	mov	DWORD PTR 72[rsp], 100
	.loc 1 220 37 discriminator 1 view .LVU518
	mov	r14d, 100
.LBE67:
.LBE96:
	.loc 1 228 17 view .LVU519
	xor	edi, edi
.LBB97:
.LBB68:
	.loc 1 220 9 view .LVU520
	mov	r13d, 512
.LVL164:
	.loc 1 220 9 view .LVU521
	jmp	.L108
.LVL165:
.L126:
	.loc 1 220 9 view .LVU522
.LBE68:
.LBE97:
	.loc 1 243 9 is_stmt 1 view .LVU523
	mov	ecx, 2
	call	[QWORD PTR __imp___acrt_iob_func[rip]]
.LVL166:
	.loc 1 243 9 is_stmt 0 discriminator 1 view .LVU524
	mov	r9d, r13d
	mov	r8d, r13d
	lea	rdx, .LC36[rip]
	mov	rcx, rax
	call	__mingw_fprintf
.LVL167:
	.loc 1 244 9 is_stmt 1 view .LVU525
	jmp	.L142
	.cfi_endproc
.LFE35:
	.seh_endproc
	.section .rdata,"dr"
	.align 4
.LC0:
	.long	991775058
	.align 4
.LC1:
	.long	1047904911
	.align 4
.LC2:
	.long	1056964608
	.align 4
.LC10:
	.long	1084227584
	.align 4
.LC11:
	.long	1092616192
	.align 4
.LC12:
	.long	1097859072
	.align 4
.LC13:
	.long	1101004800
	.align 4
.LC14:
	.long	1103626240
	.align 4
.LC15:
	.long	1106247680
	.align 4
.LC16:
	.long	1108082688
	.align 4
.LC17:
	.long	1109393408
	.align 4
.LC18:
	.long	1110704128
	.align 4
.LC19:
	.long	1112014848
	.align 4
.LC20:
	.long	1113325568
	.align 4
.LC21:
	.long	1114636288
	.align 4
.LC22:
	.long	1115815936
	.align 4
.LC23:
	.long	1116471296
	.align 4
.LC24:
	.long	1117126656
	.align 4
.LC25:
	.long	1117782016
	.align 4
.LC26:
	.long	1118437376
	.align 4
.LC27:
	.long	1119092736
	.align 4
.LC28:
	.long	1119748096
	.align 16
.LC30:
	.long	1
	.long	2
	.long	3
	.long	4
	.align 4
.LC37:
	.long	1120403456
	.align 16
.LC39:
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
	.long	0x121a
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
	.secrel32	.LLRL83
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
	.uleb128 0x12
	.long	0x7d
	.uleb128 0x15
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
	.uleb128 0x12
	.long	0xda
	.uleb128 0x6
	.byte	0x4
	.byte	0x5
	.ascii "long int\0"
	.uleb128 0x8
	.long	0x7d
	.uleb128 0x8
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
	.uleb128 0x15
	.ascii "uint32_t\0"
	.byte	0x3
	.byte	0x28
	.byte	0x14
	.long	0xfc
	.uleb128 0x1b
	.ascii "_iobuf\0"
	.byte	0x30
	.byte	0x4
	.byte	0x21
	.byte	0xa
	.long	0x1ef
	.uleb128 0x9
	.ascii "_ptr\0"
	.byte	0x4
	.byte	0x25
	.byte	0xb
	.long	0xf2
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
	.long	0xf2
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
	.long	0xf2
	.byte	0x28
	.byte	0
	.uleb128 0x15
	.ascii "FILE\0"
	.byte	0x4
	.byte	0x2f
	.byte	0x19
	.long	0x15f
	.uleb128 0x12
	.long	0x6a
	.uleb128 0x6
	.byte	0x10
	.byte	0x4
	.ascii "long double\0"
	.uleb128 0x1b
	.ascii "stats\0"
	.byte	0x60
	.byte	0x1
	.byte	0x31
	.byte	0x8
	.long	0x24b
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
	.long	0x250
	.byte	0xc
	.byte	0
	.uleb128 0x12
	.long	0x210
	.uleb128 0x21
	.long	0xda
	.long	0x260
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
	.long	0x27e
	.uleb128 0x4
	.long	0xda
	.uleb128 0x4
	.long	0x27e
	.byte	0
	.uleb128 0x8
	.long	0x1ef
	.uleb128 0x13
	.ascii "memset\0"
	.byte	0x5
	.byte	0x35
	.byte	0x12
	.long	0x2a6
	.long	0x2a6
	.uleb128 0x4
	.long	0x2a6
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
	.long	0xe6
	.long	0x2cc
	.uleb128 0x4
	.long	0x2d1
	.uleb128 0x4
	.long	0x2db
	.uleb128 0x4
	.long	0xda
	.byte	0
	.uleb128 0x8
	.long	0x85
	.uleb128 0x1c
	.long	0x2cc
	.uleb128 0x8
	.long	0xf2
	.uleb128 0x1c
	.long	0x2d6
	.uleb128 0x13
	.ascii "strcmp\0"
	.byte	0x5
	.byte	0x3f
	.byte	0xf
	.long	0xda
	.long	0x2fe
	.uleb128 0x4
	.long	0x2cc
	.uleb128 0x4
	.long	0x2cc
	.byte	0
	.uleb128 0xd
	.ascii "fclose\0"
	.byte	0x4
	.word	0x21f
	.byte	0xf
	.long	0xda
	.long	0x318
	.uleb128 0x4
	.long	0x27e
	.byte	0
	.uleb128 0x13
	.ascii "strerror\0"
	.byte	0x5
	.byte	0x59
	.byte	0x19
	.long	0xf2
	.long	0x333
	.uleb128 0x4
	.long	0xda
	.byte	0
	.uleb128 0x24
	.ascii "_errno\0"
	.byte	0x7
	.byte	0x11
	.byte	0x1d
	.long	0xf7
	.uleb128 0xd
	.ascii "fopen\0"
	.byte	0x4
	.word	0x23b
	.byte	0x11
	.long	0x27e
	.long	0x360
	.uleb128 0x4
	.long	0x2d1
	.uleb128 0x4
	.long	0x2d1
	.byte	0
	.uleb128 0x25
	.ascii "free\0"
	.byte	0x6
	.word	0x1c8
	.byte	0x10
	.long	0x374
	.uleb128 0x4
	.long	0x2a6
	.byte	0
	.uleb128 0x26
	.ascii "fprintf\0"
	.byte	0x4
	.word	0x15a
	.byte	0x5
	.ascii "__mingw_fprintf\0"
	.long	0xda
	.long	0x3a5
	.uleb128 0x4
	.long	0x27e
	.uleb128 0x4
	.long	0x2cc
	.uleb128 0x27
	.byte	0
	.uleb128 0xd
	.ascii "malloc\0"
	.byte	0x6
	.word	0x1c9
	.byte	0x11
	.long	0x2a6
	.long	0x3bf
	.uleb128 0x4
	.long	0x99
	.byte	0
	.uleb128 0xd
	.ascii "calloc\0"
	.byte	0x6
	.word	0x1c7
	.byte	0x11
	.long	0x2a6
	.long	0x3de
	.uleb128 0x4
	.long	0x99
	.uleb128 0x4
	.long	0x99
	.byte	0
	.uleb128 0x13
	.ascii "__acrt_iob_func\0"
	.byte	0x4
	.byte	0x65
	.byte	0x17
	.long	0x27e
	.long	0x400
	.uleb128 0x4
	.long	0xfc
	.byte	0
	.uleb128 0x28
	.ascii "main\0"
	.byte	0x1
	.byte	0xe1
	.byte	0x5
	.long	0xda
	.quad	.LFB35
	.quad	.LFE35-.LFB35
	.uleb128 0x1
	.byte	0x9c
	.long	0xb64
	.uleb128 0x5
	.ascii "argc\0"
	.byte	0xe1
	.byte	0xe
	.long	0xda
	.secrel32	.LLST48
	.secrel32	.LVUS48
	.uleb128 0x5
	.ascii "argv\0"
	.byte	0xe1
	.byte	0x1b
	.long	0x2d6
	.secrel32	.LLST49
	.secrel32	.LVUS49
	.uleb128 0x16
	.ascii "n\0"
	.byte	0xe2
	.byte	0x9
	.long	0xda
	.uleb128 0x3
	.byte	0x91
	.sleb128 -232
	.uleb128 0x16
	.ascii "steps\0"
	.byte	0xe3
	.byte	0x9
	.long	0xda
	.uleb128 0x3
	.byte	0x91
	.sleb128 -228
	.uleb128 0x29
	.secrel32	.LASF2
	.byte	0x1
	.byte	0xe4
	.byte	0x11
	.long	0x2cc
	.secrel32	.LLST50
	.secrel32	.LVUS50
	.uleb128 0x3
	.ascii "rc\0"
	.byte	0xe6
	.byte	0x9
	.long	0xda
	.secrel32	.LLST51
	.secrel32	.LVUS51
	.uleb128 0x3
	.ascii "cells\0"
	.byte	0xee
	.byte	0xc
	.long	0x8a
	.secrel32	.LLST52
	.secrel32	.LVUS52
	.uleb128 0x3
	.ascii "cur\0"
	.byte	0xef
	.byte	0xc
	.long	0xb64
	.secrel32	.LLST53
	.secrel32	.LVUS53
	.uleb128 0x3
	.ascii "next\0"
	.byte	0xf0
	.byte	0xc
	.long	0xb64
	.secrel32	.LLST54
	.secrel32	.LVUS54
	.uleb128 0x3
	.ascii "metal\0"
	.byte	0xf1
	.byte	0xa
	.long	0xf7
	.secrel32	.LLST55
	.secrel32	.LVUS55
	.uleb128 0x3
	.ascii "out\0"
	.byte	0xfd
	.byte	0xb
	.long	0x27e
	.secrel32	.LLST56
	.secrel32	.LVUS56
	.uleb128 0x2a
	.ascii "st\0"
	.byte	0x1
	.word	0x10d
	.byte	0x12
	.long	0x210
	.uleb128 0x3
	.byte	0x91
	.sleb128 -224
	.uleb128 0x2b
	.secrel32	.LLRL74
	.long	0x695
	.uleb128 0x1d
	.ascii "s\0"
	.word	0x10e
	.byte	0xe
	.long	0xda
	.secrel32	.LLST75
	.secrel32	.LVUS75
	.uleb128 0xa
	.secrel32	.LLRL76
	.uleb128 0x1d
	.ascii "tmp\0"
	.word	0x111
	.byte	0x10
	.long	0xb64
	.secrel32	.LLST77
	.secrel32	.LVUS77
	.uleb128 0x2c
	.long	0xda8
	.quad	.LBI88
	.byte	.LVU467
	.secrel32	.LLRL78
	.byte	0x1
	.word	0x119
	.byte	0xd
	.long	0x60d
	.uleb128 0xb
	.long	0xdba
	.secrel32	.LLST79
	.secrel32	.LVUS79
	.uleb128 0xb
	.long	0xdc3
	.secrel32	.LLST80
	.secrel32	.LVUS80
	.uleb128 0xb
	.long	0xdd2
	.secrel32	.LLST81
	.secrel32	.LVUS81
	.uleb128 0x2d
	.long	0xddb
	.quad	.LBB90
	.quad	.LBE90-.LBB90
	.long	0x5c0
	.uleb128 0xe
	.long	0xddc
	.secrel32	.LLST82
	.secrel32	.LVUS82
	.uleb128 0xf
	.quad	.LVL140
	.long	0x374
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
	.byte	0
	.byte	0
	.uleb128 0x2
	.quad	.LVL138
	.long	0x374
	.long	0x5f3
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
	.quad	.LC44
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
	.long	0x260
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
	.long	0xfcf
	.long	0x637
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
	.long	0xf41
	.long	0x655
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
	.long	0xe9f
	.long	0x673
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
	.long	0xdec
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
	.long	0xb69
	.quad	.LBI58
	.byte	.LVU295
	.secrel32	.LLRL57
	.byte	0x1
	.byte	0xe6
	.byte	0xe
	.long	0x81d
	.uleb128 0xb
	.long	0xb7f
	.secrel32	.LLST58
	.secrel32	.LVUS58
	.uleb128 0xb
	.long	0xb8b
	.secrel32	.LLST59
	.secrel32	.LVUS59
	.uleb128 0xb
	.long	0xb97
	.secrel32	.LLST60
	.secrel32	.LVUS60
	.uleb128 0xb
	.long	0xba0
	.secrel32	.LLST61
	.secrel32	.LVUS61
	.uleb128 0xb
	.long	0xbad
	.secrel32	.LLST62
	.secrel32	.LVUS62
	.uleb128 0x17
	.long	0xbb9
	.secrel32	.LLRL63
	.uleb128 0xe
	.long	0xbba
	.secrel32	.LLST64
	.secrel32	.LVUS64
	.uleb128 0x2
	.quad	.LVL80
	.long	0xbca
	.long	0x71e
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x51
	.uleb128 0x3
	.byte	0x91
	.sleb128 -232
	.byte	0
	.uleb128 0x2
	.quad	.LVL84
	.long	0x2e0
	.long	0x743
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
	.quad	.LC31
	.byte	0
	.uleb128 0x2
	.quad	.LVL85
	.long	0x2e0
	.long	0x768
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
	.quad	.LVL88
	.long	0xbca
	.long	0x781
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x51
	.uleb128 0x3
	.byte	0x91
	.sleb128 -228
	.byte	0
	.uleb128 0x2
	.quad	.LVL94
	.long	0x2e0
	.long	0x7a6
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
	.quad	.LVL149
	.long	0x2e0
	.long	0x7cb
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
	.quad	.LVL150
	.long	0x2e0
	.long	0x7f0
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
	.quad	.LVL152
	.long	0x3de
	.long	0x807
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x52
	.uleb128 0x1
	.byte	0x31
	.byte	0
	.uleb128 0xf
	.quad	.LVL153
	.long	0xc77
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
	.long	0x117b
	.secrel32	.LLRL65
	.byte	0xfa
	.long	0x88e
	.uleb128 0x14
	.long	0x1190
	.uleb128 0x14
	.long	0x119d
	.uleb128 0xe
	.long	0x11aa
	.secrel32	.LLST66
	.secrel32	.LVUS66
	.uleb128 0x2f
	.long	0x11b7
	.quad	.LBB73
	.quad	.LBE73-.LBB73
	.uleb128 0x30
	.long	0x11b8
	.uleb128 0x31
	.long	0x11c3
	.quad	.LBI74
	.byte	.LVU373
	.secrel32	.LLRL67
	.byte	0x1
	.byte	0x43
	.byte	0x1a
	.uleb128 0xb
	.long	0x11d7
	.secrel32	.LLST68
	.secrel32	.LVUS68
	.uleb128 0xe
	.long	0x11e4
	.secrel32	.LLST69
	.secrel32	.LVUS69
	.byte	0
	.byte	0
	.byte	0
	.uleb128 0x1e
	.long	0x113b
	.secrel32	.LLRL70
	.byte	0xfb
	.long	0x8d5
	.uleb128 0x14
	.long	0x1152
	.uleb128 0x14
	.long	0x115b
	.uleb128 0x17
	.long	0x1164
	.secrel32	.LLRL70
	.uleb128 0xe
	.long	0x1165
	.secrel32	.LLST71
	.secrel32	.LVUS71
	.uleb128 0x17
	.long	0x116e
	.secrel32	.LLRL72
	.uleb128 0xe
	.long	0x116f
	.secrel32	.LLST73
	.secrel32	.LVUS73
	.byte	0
	.byte	0
	.byte	0
	.uleb128 0x10
	.quad	.LVL76
	.long	0x11f3
	.uleb128 0x2
	.quad	.LVL90
	.long	0x3de
	.long	0x8f9
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x52
	.uleb128 0x1
	.byte	0x32
	.byte	0
	.uleb128 0x2
	.quad	.LVL91
	.long	0xc77
	.long	0x911
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x51
	.uleb128 0x2
	.byte	0x73
	.sleb128 0
	.byte	0
	.uleb128 0x2
	.quad	.LVL101
	.long	0x3bf
	.long	0x92e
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
	.quad	.LVL104
	.long	0x3bf
	.long	0x94d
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
	.quad	.LVL106
	.long	0x3a5
	.long	0x965
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x52
	.uleb128 0x2
	.byte	0x74
	.sleb128 0
	.byte	0
	.uleb128 0x2
	.quad	.LVL124
	.long	0x3de
	.long	0x97c
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x52
	.uleb128 0x1
	.byte	0x31
	.byte	0
	.uleb128 0x2
	.quad	.LVL126
	.long	0x342
	.long	0x9a1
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
	.quad	.LC40
	.byte	0
	.uleb128 0x2
	.quad	.LVL128
	.long	0x374
	.long	0x9da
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
	.quad	.LC42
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
	.long	0x1202
	.long	0xa0a
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x52
	.uleb128 0x9
	.byte	0x3
	.quad	.LC43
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
	.long	0x3de
	.long	0xa21
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x52
	.uleb128 0x1
	.byte	0x31
	.byte	0
	.uleb128 0x2
	.quad	.LVL144
	.long	0x2fe
	.long	0xa39
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x52
	.uleb128 0x2
	.byte	0x73
	.sleb128 0
	.byte	0
	.uleb128 0x2
	.quad	.LVL145
	.long	0x360
	.long	0xa51
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x52
	.uleb128 0x2
	.byte	0x76
	.sleb128 0
	.byte	0
	.uleb128 0x2
	.quad	.LVL146
	.long	0x360
	.long	0xa69
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x52
	.uleb128 0x2
	.byte	0x7c
	.sleb128 0
	.byte	0
	.uleb128 0x2
	.quad	.LVL147
	.long	0x360
	.long	0xa81
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x52
	.uleb128 0x2
	.byte	0x7f
	.sleb128 0
	.byte	0
	.uleb128 0x10
	.quad	.LVL155
	.long	0x333
	.uleb128 0x10
	.quad	.LVL156
	.long	0x318
	.uleb128 0x2
	.quad	.LVL158
	.long	0x3de
	.long	0xab2
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x52
	.uleb128 0x1
	.byte	0x32
	.byte	0
	.uleb128 0x2
	.quad	.LVL159
	.long	0x374
	.long	0xadd
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x51
	.uleb128 0x9
	.byte	0x3
	.quad	.LC41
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
	.long	0x360
	.long	0xaf5
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x52
	.uleb128 0x2
	.byte	0x7c
	.sleb128 0
	.byte	0
	.uleb128 0x2
	.quad	.LVL161
	.long	0x360
	.long	0xb0d
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x52
	.uleb128 0x2
	.byte	0x76
	.sleb128 0
	.byte	0
	.uleb128 0x2
	.quad	.LVL162
	.long	0x360
	.long	0xb25
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x52
	.uleb128 0x2
	.byte	0x7f
	.sleb128 0
	.byte	0
	.uleb128 0x2
	.quad	.LVL166
	.long	0x3de
	.long	0xb3c
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x52
	.uleb128 0x1
	.byte	0x32
	.byte	0
	.uleb128 0xf
	.quad	.LVL167
	.long	0x374
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x51
	.uleb128 0x9
	.byte	0x3
	.quad	.LC36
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
	.uleb128 0x8
	.long	0x6a
	.uleb128 0x1f
	.ascii "parse_args\0"
	.byte	0xc7
	.byte	0xc
	.long	0xda
	.long	0xbc5
	.uleb128 0x7
	.ascii "argc\0"
	.byte	0xc7
	.byte	0x1b
	.long	0xda
	.uleb128 0x7
	.ascii "argv\0"
	.byte	0xc7
	.byte	0x28
	.long	0x2d6
	.uleb128 0x7
	.ascii "n\0"
	.byte	0xc7
	.byte	0x33
	.long	0xf7
	.uleb128 0x7
	.ascii "steps\0"
	.byte	0xc7
	.byte	0x3b
	.long	0xf7
	.uleb128 0x32
	.secrel32	.LASF2
	.byte	0x1
	.byte	0xc8
	.byte	0x24
	.long	0xbc5
	.uleb128 0x11
	.uleb128 0xc
	.ascii "k\0"
	.byte	0xc9
	.byte	0xe
	.long	0xda
	.byte	0
	.byte	0
	.uleb128 0x8
	.long	0x2cc
	.uleb128 0x18
	.ascii "parse_int\0"
	.byte	0xbb
	.byte	0xc
	.long	0xda
	.quad	.LFB33
	.quad	.LFE33-.LFB33
	.uleb128 0x1
	.byte	0x9c
	.long	0xc77
	.uleb128 0x5
	.ascii "text\0"
	.byte	0xbb
	.byte	0x22
	.long	0x2cc
	.secrel32	.LLST36
	.secrel32	.LVUS36
	.uleb128 0x5
	.ascii "value\0"
	.byte	0xbb
	.byte	0x2d
	.long	0xf7
	.secrel32	.LLST37
	.secrel32	.LVUS37
	.uleb128 0x16
	.ascii "end\0"
	.byte	0xbc
	.byte	0xb
	.long	0xf2
	.uleb128 0x2
	.byte	0x91
	.sleb128 -56
	.uleb128 0x3
	.ascii "v\0"
	.byte	0xbe
	.byte	0xa
	.long	0xe6
	.secrel32	.LLST38
	.secrel32	.LVUS38
	.uleb128 0x10
	.quad	.LVL54
	.long	0x333
	.uleb128 0x2
	.quad	.LVL55
	.long	0x2a8
	.long	0xc69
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
	.quad	.LVL57
	.long	0x333
	.byte	0
	.uleb128 0x19
	.ascii "usage\0"
	.byte	0xb1
	.quad	.LFB32
	.quad	.LFE32-.LFB32
	.uleb128 0x1
	.byte	0x9c
	.long	0xda8
	.uleb128 0x5
	.ascii "f\0"
	.byte	0xb1
	.byte	0x19
	.long	0x27e
	.secrel32	.LLST34
	.secrel32	.LVUS34
	.uleb128 0x5
	.ascii "prog\0"
	.byte	0xb1
	.byte	0x28
	.long	0x2cc
	.secrel32	.LLST35
	.secrel32	.LVUS35
	.uleb128 0x2
	.quad	.LVL47
	.long	0x374
	.long	0xce6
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
	.uleb128 0x3
	.byte	0xa3
	.uleb128 0x1
	.byte	0x51
	.byte	0
	.uleb128 0x2
	.quad	.LVL48
	.long	0x374
	.long	0xd17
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
	.byte	0x38
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x59
	.uleb128 0x3
	.byte	0xa
	.word	0x1000
	.byte	0
	.uleb128 0x2
	.quad	.LVL49
	.long	0x374
	.long	0xd4a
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
	.quad	.LC7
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
	.quad	.LVL50
	.long	0x1202
	.long	0xd7a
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
	.byte	0x3e
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x59
	.uleb128 0x2
	.byte	0x73
	.sleb128 0
	.byte	0
	.uleb128 0x33
	.quad	.LVL52
	.long	0x1202
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x52
	.uleb128 0x9
	.byte	0x3
	.quad	.LC9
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
	.uleb128 0x1a
	.ascii "print_stats\0"
	.byte	0xaa
	.long	0xde7
	.uleb128 0x7
	.ascii "f\0"
	.byte	0xaa
	.byte	0x1f
	.long	0x27e
	.uleb128 0x7
	.ascii "step_no\0"
	.byte	0xaa
	.byte	0x26
	.long	0xda
	.uleb128 0x7
	.ascii "s\0"
	.byte	0xaa
	.byte	0x43
	.long	0xde7
	.uleb128 0x11
	.uleb128 0xc
	.ascii "b\0"
	.byte	0xac
	.byte	0xe
	.long	0xda
	.byte	0
	.byte	0
	.uleb128 0x8
	.long	0x24b
	.uleb128 0x19
	.ascii "temperature_hist\0"
	.byte	0x88
	.quad	.LFB30
	.quad	.LFE30-.LFB30
	.uleb128 0x1
	.byte	0x9c
	.long	0xe9a
	.uleb128 0x5
	.ascii "t\0"
	.byte	0x88
	.byte	0x2b
	.long	0xe9a
	.secrel32	.LLST39
	.secrel32	.LVUS39
	.uleb128 0x5
	.ascii "n\0"
	.byte	0x88
	.byte	0x32
	.long	0xda
	.secrel32	.LLST40
	.secrel32	.LVUS40
	.uleb128 0x5
	.ascii "hist\0"
	.byte	0x88
	.byte	0x3a
	.long	0xf7
	.secrel32	.LLST41
	.secrel32	.LVUS41
	.uleb128 0xa
	.secrel32	.LLRL42
	.uleb128 0x3
	.ascii "j\0"
	.byte	0x8b
	.byte	0xe
	.long	0xda
	.secrel32	.LLST43
	.secrel32	.LVUS43
	.uleb128 0xa
	.secrel32	.LLRL44
	.uleb128 0x3
	.ascii "i\0"
	.byte	0x8c
	.byte	0x12
	.long	0xda
	.secrel32	.LLST45
	.secrel32	.LVUS45
	.uleb128 0xa
	.secrel32	.LLRL46
	.uleb128 0x3
	.ascii "v\0"
	.byte	0x8d
	.byte	0x13
	.long	0x6a
	.secrel32	.LLST47
	.secrel32	.LVUS47
	.uleb128 0xc
	.ascii "b\0"
	.byte	0x8e
	.byte	0x11
	.long	0xda
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.uleb128 0x8
	.long	0x1fc
	.uleb128 0x18
	.ascii "max_temp\0"
	.byte	0x79
	.byte	0xe
	.long	0x6a
	.quad	.LFB29
	.quad	.LFE29-.LFB29
	.uleb128 0x1
	.byte	0x9c
	.long	0xf41
	.uleb128 0x5
	.ascii "t\0"
	.byte	0x79
	.byte	0x24
	.long	0xe9a
	.secrel32	.LLST25
	.secrel32	.LVUS25
	.uleb128 0x5
	.ascii "n\0"
	.byte	0x79
	.byte	0x2b
	.long	0xda
	.secrel32	.LLST26
	.secrel32	.LVUS26
	.uleb128 0x3
	.ascii "tmax\0"
	.byte	0x7a
	.byte	0xb
	.long	0x6a
	.secrel32	.LLST27
	.secrel32	.LVUS27
	.uleb128 0xa
	.secrel32	.LLRL28
	.uleb128 0x3
	.ascii "j\0"
	.byte	0x7c
	.byte	0xe
	.long	0xda
	.secrel32	.LLST29
	.secrel32	.LVUS29
	.uleb128 0xa
	.secrel32	.LLRL30
	.uleb128 0x3
	.ascii "i\0"
	.byte	0x7d
	.byte	0x12
	.long	0xda
	.secrel32	.LLST31
	.secrel32	.LVUS31
	.uleb128 0xa
	.secrel32	.LLRL32
	.uleb128 0x3
	.ascii "v\0"
	.byte	0x7e
	.byte	0x13
	.long	0x6a
	.secrel32	.LLST33
	.secrel32	.LVUS33
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.uleb128 0x18
	.ascii "total_heat\0"
	.byte	0x6d
	.byte	0xf
	.long	0x73
	.quad	.LFB28
	.quad	.LFE28-.LFB28
	.uleb128 0x1
	.byte	0x9c
	.long	0xfcf
	.uleb128 0x5
	.ascii "t\0"
	.byte	0x6d
	.byte	0x27
	.long	0xe9a
	.secrel32	.LLST18
	.secrel32	.LVUS18
	.uleb128 0x5
	.ascii "n\0"
	.byte	0x6d
	.byte	0x2e
	.long	0xda
	.secrel32	.LLST19
	.secrel32	.LVUS19
	.uleb128 0x3
	.ascii "total\0"
	.byte	0x6e
	.byte	0xc
	.long	0x73
	.secrel32	.LLST20
	.secrel32	.LVUS20
	.uleb128 0xa
	.secrel32	.LLRL21
	.uleb128 0x3
	.ascii "j\0"
	.byte	0x70
	.byte	0xe
	.long	0xda
	.secrel32	.LLST22
	.secrel32	.LVUS22
	.uleb128 0xa
	.secrel32	.LLRL23
	.uleb128 0x3
	.ascii "i\0"
	.byte	0x71
	.byte	0x12
	.long	0xda
	.secrel32	.LLST24
	.secrel32	.LVUS24
	.byte	0
	.byte	0
	.byte	0
	.uleb128 0x19
	.ascii "step\0"
	.byte	0x51
	.quad	.LFB27
	.quad	.LFE27-.LFB27
	.uleb128 0x1
	.byte	0x9c
	.long	0x1136
	.uleb128 0x5
	.ascii "cur\0"
	.byte	0x51
	.byte	0x1f
	.long	0xe9a
	.secrel32	.LLST0
	.secrel32	.LVUS0
	.uleb128 0x5
	.ascii "next\0"
	.byte	0x51
	.byte	0x2b
	.long	0xb64
	.secrel32	.LLST1
	.secrel32	.LVUS1
	.uleb128 0x5
	.ascii "metal\0"
	.byte	0x51
	.byte	0x3c
	.long	0x1136
	.secrel32	.LLST2
	.secrel32	.LVUS2
	.uleb128 0x5
	.ascii "n\0"
	.byte	0x51
	.byte	0x47
	.long	0xda
	.secrel32	.LLST3
	.secrel32	.LVUS3
	.uleb128 0x34
	.quad	.LBB5
	.quad	.LBE5-.LBB5
	.uleb128 0x3
	.ascii "i\0"
	.byte	0x52
	.byte	0xe
	.long	0xda
	.secrel32	.LLST4
	.secrel32	.LVUS4
	.uleb128 0xa
	.secrel32	.LLRL5
	.uleb128 0x3
	.ascii "j\0"
	.byte	0x53
	.byte	0x12
	.long	0xda
	.secrel32	.LLST6
	.secrel32	.LVUS6
	.uleb128 0xa
	.secrel32	.LLRL7
	.uleb128 0xc
	.ascii "k\0"
	.byte	0x54
	.byte	0x14
	.long	0x8a
	.uleb128 0x3
	.ascii "am\0"
	.byte	0x56
	.byte	0x13
	.long	0x6a
	.secrel32	.LLST8
	.secrel32	.LVUS8
	.uleb128 0x3
	.ascii "an\0"
	.byte	0x57
	.byte	0x13
	.long	0x6a
	.secrel32	.LLST9
	.secrel32	.LVUS9
	.uleb128 0x3
	.ascii "as\0"
	.byte	0x58
	.byte	0x13
	.long	0x6a
	.secrel32	.LLST10
	.secrel32	.LVUS10
	.uleb128 0x3
	.ascii "aw\0"
	.byte	0x59
	.byte	0x13
	.long	0x6a
	.secrel32	.LLST11
	.secrel32	.LVUS11
	.uleb128 0x3
	.ascii "ae\0"
	.byte	0x5a
	.byte	0x13
	.long	0x6a
	.secrel32	.LLST12
	.secrel32	.LVUS12
	.uleb128 0x3
	.ascii "cn\0"
	.byte	0x5c
	.byte	0x13
	.long	0x6a
	.secrel32	.LLST13
	.secrel32	.LVUS13
	.uleb128 0x3
	.ascii "cs\0"
	.byte	0x5d
	.byte	0x13
	.long	0x6a
	.secrel32	.LLST14
	.secrel32	.LVUS14
	.uleb128 0x3
	.ascii "cw\0"
	.byte	0x5e
	.byte	0x13
	.long	0x6a
	.secrel32	.LLST15
	.secrel32	.LVUS15
	.uleb128 0x3
	.ascii "ce\0"
	.byte	0x5f
	.byte	0x13
	.long	0x6a
	.secrel32	.LLST16
	.secrel32	.LVUS16
	.uleb128 0x3
	.ascii "v\0"
	.byte	0x60
	.byte	0x13
	.long	0x6a
	.secrel32	.LLST17
	.secrel32	.LVUS17
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.uleb128 0x8
	.long	0xe1
	.uleb128 0x1a
	.ascii "init_temperature\0"
	.byte	0x46
	.long	0x117b
	.uleb128 0x7
	.ascii "t\0"
	.byte	0x46
	.byte	0x25
	.long	0xb64
	.uleb128 0x7
	.ascii "n\0"
	.byte	0x46
	.byte	0x2c
	.long	0xda
	.uleb128 0x11
	.uleb128 0xc
	.ascii "i\0"
	.byte	0x47
	.byte	0xe
	.long	0xda
	.uleb128 0x11
	.uleb128 0xc
	.ascii "j\0"
	.byte	0x48
	.byte	0x12
	.long	0xda
	.byte	0
	.byte	0
	.byte	0
	.uleb128 0x1a
	.ascii "init_materials\0"
	.byte	0x40
	.long	0x11c3
	.uleb128 0x7
	.ascii "metal\0"
	.byte	0x40
	.byte	0x21
	.long	0xf7
	.uleb128 0x7
	.ascii "cells\0"
	.byte	0x40
	.byte	0x2f
	.long	0x8a
	.uleb128 0xc
	.ascii "state\0"
	.byte	0x41
	.byte	0xe
	.long	0x14e
	.uleb128 0x11
	.uleb128 0xc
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
	.long	0x14e
	.long	0x11ee
	.uleb128 0x7
	.ascii "state\0"
	.byte	0x37
	.byte	0x24
	.long	0x11ee
	.uleb128 0xc
	.ascii "x\0"
	.byte	0x38
	.byte	0xe
	.long	0x14e
	.byte	0
	.uleb128 0x8
	.long	0x14e
	.uleb128 0x35
	.ascii "__main\0"
	.ascii "__main\0"
	.uleb128 0x36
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
	.uleb128 0x8
	.uleb128 0xf
	.byte	0
	.uleb128 0xb
	.uleb128 0x21
	.sleb128 8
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
	.uleb128 0xb
	.byte	0x1
	.uleb128 0x55
	.uleb128 0x17
	.byte	0
	.byte	0
	.uleb128 0xb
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
	.uleb128 0xc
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
	.uleb128 0x26
	.byte	0
	.uleb128 0x49
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x13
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
	.uleb128 0x14
	.uleb128 0x5
	.byte	0
	.uleb128 0x31
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x15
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
	.uleb128 0x16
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
	.uleb128 0x17
	.uleb128 0xb
	.byte	0x1
	.uleb128 0x31
	.uleb128 0x13
	.uleb128 0x55
	.uleb128 0x17
	.byte	0
	.byte	0
	.uleb128 0x18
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
	.uleb128 0x20
	.uleb128 0x21
	.sleb128 1
	.uleb128 0x1
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x1b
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
	.uleb128 0x1c
	.uleb128 0x37
	.byte	0
	.uleb128 0x49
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
	.uleb128 0xb
	.byte	0x1
	.uleb128 0x31
	.uleb128 0x13
	.uleb128 0x11
	.uleb128 0x1
	.uleb128 0x12
	.uleb128 0x7
	.byte	0
	.byte	0
	.uleb128 0x30
	.uleb128 0x34
	.byte	0
	.uleb128 0x31
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x31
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
	.uleb128 0x32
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
	.uleb128 0x33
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
	.uleb128 0x34
	.uleb128 0xb
	.byte	0x1
	.uleb128 0x11
	.uleb128 0x1
	.uleb128 0x12
	.uleb128 0x7
	.byte	0
	.byte	0
	.uleb128 0x35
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
	.uleb128 0x36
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
	.uleb128 .LVU289
	.uleb128 .LVU289
	.uleb128 .LVU321
	.uleb128 .LVU321
	.uleb128 .LVU328
	.uleb128 .LVU328
	.uleb128 .LVU343
	.uleb128 .LVU343
	.uleb128 .LVU493
	.uleb128 .LVU493
	.uleb128 .LVU505
	.uleb128 .LVU505
	.uleb128 .LVU517
	.uleb128 .LVU517
	.uleb128 .LVU521
	.uleb128 .LVU521
	.uleb128 0
.LLST48:
	.byte	0x6
	.quad	.LVL75
	.byte	0x4
	.uleb128 .LVL75-.LVL75
	.uleb128 .LVL76-1-.LVL75
	.uleb128 0x1
	.byte	0x52
	.byte	0x4
	.uleb128 .LVL76-1-.LVL75
	.uleb128 .LVL89-.LVL75
	.uleb128 0x1
	.byte	0x5d
	.byte	0x4
	.uleb128 .LVL89-.LVL75
	.uleb128 .LVL93-.LVL75
	.uleb128 0x4
	.byte	0xa3
	.uleb128 0x1
	.byte	0x52
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL93-.LVL75
	.uleb128 .LVL98-.LVL75
	.uleb128 0x1
	.byte	0x5d
	.byte	0x4
	.uleb128 .LVL98-.LVL75
	.uleb128 .LVL148-.LVL75
	.uleb128 0x4
	.byte	0xa3
	.uleb128 0x1
	.byte	0x52
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL148-.LVL75
	.uleb128 .LVL154-.LVL75
	.uleb128 0x1
	.byte	0x5d
	.byte	0x4
	.uleb128 .LVL154-.LVL75
	.uleb128 .LVL163-.LVL75
	.uleb128 0x4
	.byte	0xa3
	.uleb128 0x1
	.byte	0x52
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL163-.LVL75
	.uleb128 .LVL164-.LVL75
	.uleb128 0x1
	.byte	0x5d
	.byte	0x4
	.uleb128 .LVL164-.LVL75
	.uleb128 .LFE35-.LVL75
	.uleb128 0x4
	.byte	0xa3
	.uleb128 0x1
	.byte	0x52
	.byte	0x9f
	.byte	0
.LVUS49:
	.uleb128 0
	.uleb128 .LVU289
	.uleb128 .LVU289
	.uleb128 .LVU327
	.uleb128 .LVU327
	.uleb128 .LVU328
	.uleb128 .LVU328
	.uleb128 .LVU358
	.uleb128 .LVU358
	.uleb128 .LVU493
	.uleb128 .LVU493
	.uleb128 .LVU505
	.uleb128 .LVU505
	.uleb128 .LVU517
	.uleb128 .LVU517
	.uleb128 .LVU522
	.uleb128 .LVU522
	.uleb128 0
.LLST49:
	.byte	0x6
	.quad	.LVL75
	.byte	0x4
	.uleb128 .LVL75-.LVL75
	.uleb128 .LVL76-1-.LVL75
	.uleb128 0x1
	.byte	0x51
	.byte	0x4
	.uleb128 .LVL76-1-.LVL75
	.uleb128 .LVL92-.LVL75
	.uleb128 0x1
	.byte	0x5c
	.byte	0x4
	.uleb128 .LVL92-.LVL75
	.uleb128 .LVL93-.LVL75
	.uleb128 0x4
	.byte	0xa3
	.uleb128 0x1
	.byte	0x51
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL93-.LVL75
	.uleb128 .LVL103-.LVL75
	.uleb128 0x1
	.byte	0x5c
	.byte	0x4
	.uleb128 .LVL103-.LVL75
	.uleb128 .LVL148-.LVL75
	.uleb128 0x4
	.byte	0xa3
	.uleb128 0x1
	.byte	0x51
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL148-.LVL75
	.uleb128 .LVL154-.LVL75
	.uleb128 0x1
	.byte	0x5c
	.byte	0x4
	.uleb128 .LVL154-.LVL75
	.uleb128 .LVL163-.LVL75
	.uleb128 0x4
	.byte	0xa3
	.uleb128 0x1
	.byte	0x51
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL163-.LVL75
	.uleb128 .LVL165-.LVL75
	.uleb128 0x1
	.byte	0x5c
	.byte	0x4
	.uleb128 .LVL165-.LVL75
	.uleb128 .LFE35-.LVL75
	.uleb128 0x4
	.byte	0xa3
	.uleb128 0x1
	.byte	0x51
	.byte	0x9f
	.byte	0
.LVUS50:
	.uleb128 .LVU294
	.uleb128 .LVU300
	.uleb128 .LVU338
	.uleb128 .LVU339
	.uleb128 .LVU517
	.uleb128 .LVU522
.LLST50:
	.byte	0x6
	.quad	.LVL77
	.byte	0x4
	.uleb128 .LVL77-.LVL77
	.uleb128 .LVL78-.LVL77
	.uleb128 0x2
	.byte	0x30
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL97-.LVL77
	.uleb128 .LVL97-.LVL77
	.uleb128 0x1
	.byte	0x55
	.byte	0x4
	.uleb128 .LVL163-.LVL77
	.uleb128 .LVL165-.LVL77
	.uleb128 0x2
	.byte	0x30
	.byte	0x9f
	.byte	0
.LVUS51:
	.uleb128 .LVU347
	.uleb128 .LVU493
	.uleb128 .LVU502
	.uleb128 .LVU505
	.uleb128 .LVU505
	.uleb128 .LVU517
	.uleb128 .LVU522
	.uleb128 0
.LLST51:
	.byte	0x6
	.quad	.LVL99
	.byte	0x4
	.uleb128 .LVL99-.LVL99
	.uleb128 .LVL148-.LVL99
	.uleb128 0x2
	.byte	0x30
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL153-.LVL99
	.uleb128 .LVL154-.LVL99
	.uleb128 0x2
	.byte	0x31
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL154-.LVL99
	.uleb128 .LVL163-.LVL99
	.uleb128 0x2
	.byte	0x30
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL165-.LVL99
	.uleb128 .LFE35-.LVL99
	.uleb128 0x2
	.byte	0x30
	.byte	0x9f
	.byte	0
.LVUS52:
	.uleb128 .LVU353
	.uleb128 .LVU357
	.uleb128 .LVU357
	.uleb128 .LVU360
	.uleb128 .LVU360
	.uleb128 .LVU397
	.uleb128 .LVU397
	.uleb128 .LVU493
	.uleb128 .LVU505
	.uleb128 .LVU517
	.uleb128 .LVU522
	.uleb128 0
.LLST52:
	.byte	0x6
	.quad	.LVL100
	.byte	0x4
	.uleb128 .LVL100-.LVL100
	.uleb128 .LVL102-.LVL100
	.uleb128 0x1
	.byte	0x54
	.byte	0x4
	.uleb128 .LVL102-.LVL100
	.uleb128 .LVL104-1-.LVL100
	.uleb128 0x1
	.byte	0x52
	.byte	0x4
	.uleb128 .LVL104-1-.LVL100
	.uleb128 .LVL115-.LVL100
	.uleb128 0x5
	.byte	0x73
	.sleb128 0
	.byte	0x12
	.byte	0x1e
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL115-.LVL100
	.uleb128 .LVL148-.LVL100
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
	.uleb128 .LVL154-.LVL100
	.uleb128 .LVL163-.LVL100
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
	.uleb128 .LVL165-.LVL100
	.uleb128 .LFE35-.LVL100
	.uleb128 0x5
	.byte	0x73
	.sleb128 0
	.byte	0x12
	.byte	0x1e
	.byte	0x9f
	.byte	0
.LVUS53:
	.uleb128 .LVU358
	.uleb128 .LVU360
	.uleb128 .LVU360
	.uleb128 .LVU445
	.uleb128 .LVU445
	.uleb128 .LVU449
	.uleb128 .LVU449
	.uleb128 .LVU452
	.uleb128 .LVU452
	.uleb128 .LVU493
	.uleb128 .LVU505
	.uleb128 .LVU517
	.uleb128 .LVU522
	.uleb128 0
.LLST53:
	.byte	0x6
	.quad	.LVL103
	.byte	0x4
	.uleb128 .LVL103-.LVL103
	.uleb128 .LVL104-1-.LVL103
	.uleb128 0x1
	.byte	0x50
	.byte	0x4
	.uleb128 .LVL104-1-.LVL103
	.uleb128 .LVL130-.LVL103
	.uleb128 0x1
	.byte	0x5c
	.byte	0x4
	.uleb128 .LVL130-.LVL103
	.uleb128 .LVL133-.LVL103
	.uleb128 0x1
	.byte	0x56
	.byte	0x4
	.uleb128 .LVL133-.LVL103
	.uleb128 .LVL134-.LVL103
	.uleb128 0x1
	.byte	0x5c
	.byte	0x4
	.uleb128 .LVL134-.LVL103
	.uleb128 .LVL148-.LVL103
	.uleb128 0x1
	.byte	0x56
	.byte	0x4
	.uleb128 .LVL154-.LVL103
	.uleb128 .LVL163-.LVL103
	.uleb128 0x1
	.byte	0x5c
	.byte	0x4
	.uleb128 .LVL165-.LVL103
	.uleb128 .LFE35-.LVL103
	.uleb128 0x1
	.byte	0x5c
	.byte	0
.LVUS54:
	.uleb128 .LVU362
	.uleb128 .LVU364
	.uleb128 .LVU364
	.uleb128 .LVU401
	.uleb128 .LVU401
	.uleb128 .LVU444
	.uleb128 .LVU444
	.uleb128 .LVU445
	.uleb128 .LVU445
	.uleb128 .LVU448
	.uleb128 .LVU448
	.uleb128 .LVU449
	.uleb128 .LVU449
	.uleb128 .LVU453
	.uleb128 .LVU453
	.uleb128 .LVU493
	.uleb128 .LVU505
	.uleb128 .LVU512
	.uleb128 .LVU522
	.uleb128 0
.LLST54:
	.byte	0x6
	.quad	.LVL105
	.byte	0x4
	.uleb128 .LVL105-.LVL105
	.uleb128 .LVL106-1-.LVL105
	.uleb128 0x1
	.byte	0x50
	.byte	0x4
	.uleb128 .LVL106-1-.LVL105
	.uleb128 .LVL117-.LVL105
	.uleb128 0x1
	.byte	0x56
	.byte	0x4
	.uleb128 .LVL117-.LVL105
	.uleb128 .LVL129-.LVL105
	.uleb128 0x3
	.byte	0x91
	.sleb128 -264
	.byte	0x4
	.uleb128 .LVL129-.LVL105
	.uleb128 .LVL130-.LVL105
	.uleb128 0x1
	.byte	0x56
	.byte	0x4
	.uleb128 .LVL130-.LVL105
	.uleb128 .LVL132-.LVL105
	.uleb128 0x1
	.byte	0x5c
	.byte	0x4
	.uleb128 .LVL132-.LVL105
	.uleb128 .LVL133-.LVL105
	.uleb128 0x1
	.byte	0x50
	.byte	0x4
	.uleb128 .LVL133-.LVL105
	.uleb128 .LVL134-.LVL105
	.uleb128 0x1
	.byte	0x56
	.byte	0x4
	.uleb128 .LVL134-.LVL105
	.uleb128 .LVL148-.LVL105
	.uleb128 0x1
	.byte	0x5c
	.byte	0x4
	.uleb128 .LVL154-.LVL105
	.uleb128 .LVL159-.LVL105
	.uleb128 0x3
	.byte	0x91
	.sleb128 -264
	.byte	0x4
	.uleb128 .LVL165-.LVL105
	.uleb128 .LFE35-.LVL105
	.uleb128 0x1
	.byte	0x56
	.byte	0
.LVUS55:
	.uleb128 .LVU366
	.uleb128 .LVU368
	.uleb128 .LVU368
	.uleb128 .LVU493
	.uleb128 .LVU505
	.uleb128 .LVU517
	.uleb128 .LVU522
	.uleb128 0
.LLST55:
	.byte	0x6
	.quad	.LVL107
	.byte	0x4
	.uleb128 .LVL107-.LVL107
	.uleb128 .LVL108-.LVL107
	.uleb128 0x1
	.byte	0x50
	.byte	0x4
	.uleb128 .LVL108-.LVL107
	.uleb128 .LVL148-.LVL107
	.uleb128 0x1
	.byte	0x5f
	.byte	0x4
	.uleb128 .LVL154-.LVL107
	.uleb128 .LVL163-.LVL107
	.uleb128 0x1
	.byte	0x5f
	.byte	0x4
	.uleb128 .LVL165-.LVL107
	.uleb128 .LFE35-.LVL107
	.uleb128 0x1
	.byte	0x5f
	.byte	0
.LVUS56:
	.uleb128 .LVU430
	.uleb128 .LVU434
	.uleb128 .LVU434
	.uleb128 .LVU435
	.uleb128 .LVU435
	.uleb128 .LVU440
	.uleb128 .LVU440
	.uleb128 .LVU493
	.uleb128 .LVU505
	.uleb128 .LVU507
	.uleb128 .LVU507
	.uleb128 .LVU510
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
.LVUS75:
	.uleb128 .LVU444
	.uleb128 .LVU445
	.uleb128 .LVU445
	.uleb128 .LVU479
	.uleb128 .LVU479
	.uleb128 .LVU482
	.uleb128 .LVU482
	.uleb128 .LVU493
.LLST75:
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
.LVUS77:
	.uleb128 .LVU445
	.uleb128 .LVU448
	.uleb128 .LVU448
	.uleb128 .LVU449
	.uleb128 .LVU451
	.uleb128 .LVU493
.LLST77:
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
.LVUS79:
	.uleb128 .LVU467
	.uleb128 .LVU480
.LLST79:
	.byte	0x8
	.quad	.LVL137
	.uleb128 .LVL142-.LVL137
	.uleb128 0x1
	.byte	0x53
	.byte	0
.LVUS80:
	.uleb128 .LVU467
	.uleb128 .LVU479
	.uleb128 .LVU479
	.uleb128 .LVU480
.LLST80:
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
.LVUS81:
	.uleb128 .LVU467
	.uleb128 .LVU480
.LLST81:
	.byte	0x8
	.quad	.LVL137
	.uleb128 .LVL142-.LVL137
	.uleb128 0x4
	.byte	0x91
	.sleb128 -224
	.byte	0x9f
	.byte	0
.LVUS82:
	.uleb128 .LVU471
	.uleb128 .LVU472
	.uleb128 .LVU472
	.uleb128 .LVU474
	.uleb128 .LVU474
	.uleb128 .LVU476
.LLST82:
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
	.uleb128 .LVU295
	.uleb128 .LVU321
	.uleb128 .LVU328
	.uleb128 .LVU343
	.uleb128 .LVU343
	.uleb128 .LVU347
	.uleb128 .LVU493
	.uleb128 .LVU502
	.uleb128 .LVU517
	.uleb128 .LVU521
	.uleb128 .LVU521
	.uleb128 .LVU522
.LLST58:
	.byte	0x6
	.quad	.LVL77
	.byte	0x4
	.uleb128 .LVL77-.LVL77
	.uleb128 .LVL89-.LVL77
	.uleb128 0x1
	.byte	0x5d
	.byte	0x4
	.uleb128 .LVL93-.LVL77
	.uleb128 .LVL98-.LVL77
	.uleb128 0x1
	.byte	0x5d
	.byte	0x4
	.uleb128 .LVL98-.LVL77
	.uleb128 .LVL99-.LVL77
	.uleb128 0x4
	.byte	0xa3
	.uleb128 0x1
	.byte	0x52
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL148-.LVL77
	.uleb128 .LVL153-.LVL77
	.uleb128 0x1
	.byte	0x5d
	.byte	0x4
	.uleb128 .LVL163-.LVL77
	.uleb128 .LVL164-.LVL77
	.uleb128 0x1
	.byte	0x5d
	.byte	0x4
	.uleb128 .LVL164-.LVL77
	.uleb128 .LVL165-.LVL77
	.uleb128 0x4
	.byte	0xa3
	.uleb128 0x1
	.byte	0x52
	.byte	0x9f
	.byte	0
.LVUS59:
	.uleb128 .LVU295
	.uleb128 .LVU321
	.uleb128 .LVU328
	.uleb128 .LVU347
	.uleb128 .LVU493
	.uleb128 .LVU502
	.uleb128 .LVU517
	.uleb128 .LVU522
.LLST59:
	.byte	0x6
	.quad	.LVL77
	.byte	0x4
	.uleb128 .LVL77-.LVL77
	.uleb128 .LVL89-.LVL77
	.uleb128 0x1
	.byte	0x5c
	.byte	0x4
	.uleb128 .LVL93-.LVL77
	.uleb128 .LVL99-.LVL77
	.uleb128 0x1
	.byte	0x5c
	.byte	0x4
	.uleb128 .LVL148-.LVL77
	.uleb128 .LVL153-.LVL77
	.uleb128 0x1
	.byte	0x5c
	.byte	0x4
	.uleb128 .LVL163-.LVL77
	.uleb128 .LVL165-.LVL77
	.uleb128 0x1
	.byte	0x5c
	.byte	0
.LVUS60:
	.uleb128 .LVU295
	.uleb128 .LVU304
	.uleb128 .LVU304
	.uleb128 .LVU305
	.uleb128 .LVU305
	.uleb128 .LVU321
	.uleb128 .LVU328
	.uleb128 .LVU347
	.uleb128 .LVU493
	.uleb128 .LVU502
	.uleb128 .LVU517
	.uleb128 .LVU522
.LLST60:
	.byte	0x6
	.quad	.LVL77
	.byte	0x4
	.uleb128 .LVL77-.LVL77
	.uleb128 .LVL79-.LVL77
	.uleb128 0x4
	.byte	0x91
	.sleb128 -232
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL79-.LVL77
	.uleb128 .LVL80-1-.LVL77
	.uleb128 0x1
	.byte	0x51
	.byte	0x4
	.uleb128 .LVL80-1-.LVL77
	.uleb128 .LVL89-.LVL77
	.uleb128 0x4
	.byte	0x91
	.sleb128 -232
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL93-.LVL77
	.uleb128 .LVL99-.LVL77
	.uleb128 0x4
	.byte	0x91
	.sleb128 -232
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL148-.LVL77
	.uleb128 .LVL153-.LVL77
	.uleb128 0x4
	.byte	0x91
	.sleb128 -232
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL163-.LVL77
	.uleb128 .LVL165-.LVL77
	.uleb128 0x4
	.byte	0x91
	.sleb128 -232
	.byte	0x9f
	.byte	0
.LVUS61:
	.uleb128 .LVU295
	.uleb128 .LVU319
	.uleb128 .LVU319
	.uleb128 .LVU320
	.uleb128 .LVU320
	.uleb128 .LVU321
	.uleb128 .LVU328
	.uleb128 .LVU347
	.uleb128 .LVU493
	.uleb128 .LVU502
	.uleb128 .LVU517
	.uleb128 .LVU522
.LLST61:
	.byte	0x6
	.quad	.LVL77
	.byte	0x4
	.uleb128 .LVL77-.LVL77
	.uleb128 .LVL87-.LVL77
	.uleb128 0x4
	.byte	0x91
	.sleb128 -228
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL87-.LVL77
	.uleb128 .LVL88-1-.LVL77
	.uleb128 0x1
	.byte	0x51
	.byte	0x4
	.uleb128 .LVL88-1-.LVL77
	.uleb128 .LVL89-.LVL77
	.uleb128 0x4
	.byte	0x91
	.sleb128 -228
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL93-.LVL77
	.uleb128 .LVL99-.LVL77
	.uleb128 0x4
	.byte	0x91
	.sleb128 -228
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL148-.LVL77
	.uleb128 .LVL153-.LVL77
	.uleb128 0x4
	.byte	0x91
	.sleb128 -228
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL163-.LVL77
	.uleb128 .LVL165-.LVL77
	.uleb128 0x4
	.byte	0x91
	.sleb128 -228
	.byte	0x9f
	.byte	0
.LVUS62:
	.uleb128 .LVU295
	.uleb128 .LVU321
	.uleb128 .LVU328
	.uleb128 .LVU347
	.uleb128 .LVU493
	.uleb128 .LVU502
	.uleb128 .LVU517
	.uleb128 .LVU522
.LLST62:
	.byte	0x6
	.quad	.LVL77
	.byte	0x4
	.uleb128 .LVL77-.LVL77
	.uleb128 .LVL89-.LVL77
	.uleb128 0x6
	.byte	0xa0
	.secrel32	.Ldebug_info0+1129
	.sleb128 0
	.byte	0x4
	.uleb128 .LVL93-.LVL77
	.uleb128 .LVL99-.LVL77
	.uleb128 0x6
	.byte	0xa0
	.secrel32	.Ldebug_info0+1129
	.sleb128 0
	.byte	0x4
	.uleb128 .LVL148-.LVL77
	.uleb128 .LVL153-.LVL77
	.uleb128 0x6
	.byte	0xa0
	.secrel32	.Ldebug_info0+1129
	.sleb128 0
	.byte	0x4
	.uleb128 .LVL163-.LVL77
	.uleb128 .LVL165-.LVL77
	.uleb128 0x6
	.byte	0xa0
	.secrel32	.Ldebug_info0+1129
	.sleb128 0
	.byte	0
.LVUS64:
	.uleb128 .LVU298
	.uleb128 .LVU300
	.uleb128 .LVU300
	.uleb128 .LVU301
	.uleb128 .LVU301
	.uleb128 .LVU307
	.uleb128 .LVU307
	.uleb128 .LVU308
	.uleb128 .LVU308
	.uleb128 .LVU316
	.uleb128 .LVU316
	.uleb128 .LVU321
	.uleb128 .LVU328
	.uleb128 .LVU332
	.uleb128 .LVU332
	.uleb128 .LVU336
	.uleb128 .LVU336
	.uleb128 .LVU339
	.uleb128 .LVU493
	.uleb128 .LVU499
	.uleb128 .LVU517
	.uleb128 .LVU522
.LLST64:
	.byte	0x6
	.quad	.LVL77
	.byte	0x4
	.uleb128 .LVL77-.LVL77
	.uleb128 .LVL78-.LVL77
	.uleb128 0x2
	.byte	0x31
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL78-.LVL77
	.uleb128 .LVL78-.LVL77
	.uleb128 0x3
	.byte	0x73
	.sleb128 -1
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL78-.LVL77
	.uleb128 .LVL81-.LVL77
	.uleb128 0x1
	.byte	0x53
	.byte	0x4
	.uleb128 .LVL81-.LVL77
	.uleb128 .LVL82-.LVL77
	.uleb128 0x3
	.byte	0x73
	.sleb128 1
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL82-.LVL77
	.uleb128 .LVL86-.LVL77
	.uleb128 0x3
	.byte	0x73
	.sleb128 -1
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL86-.LVL77
	.uleb128 .LVL89-.LVL77
	.uleb128 0x1
	.byte	0x53
	.byte	0x4
	.uleb128 .LVL93-.LVL77
	.uleb128 .LVL95-.LVL77
	.uleb128 0x3
	.byte	0x73
	.sleb128 -1
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL95-.LVL77
	.uleb128 .LVL96-.LVL77
	.uleb128 0x1
	.byte	0x53
	.byte	0x4
	.uleb128 .LVL96-.LVL77
	.uleb128 .LVL97-.LVL77
	.uleb128 0x3
	.byte	0x73
	.sleb128 -2
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL148-.LVL77
	.uleb128 .LVL151-.LVL77
	.uleb128 0x3
	.byte	0x73
	.sleb128 -1
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL163-.LVL77
	.uleb128 .LVL165-.LVL77
	.uleb128 0x2
	.byte	0x31
	.byte	0x9f
	.byte	0
.LVUS66:
	.uleb128 .LVU372
	.uleb128 .LVU382
	.uleb128 .LVU388
	.uleb128 .LVU393
.LLST66:
	.byte	0x6
	.quad	.LVL109
	.byte	0x4
	.uleb128 .LVL109-.LVL109
	.uleb128 .LVL111-.LVL109
	.uleb128 0x1
	.byte	0x51
	.byte	0x4
	.uleb128 .LVL113-.LVL109
	.uleb128 .LVL114-.LVL109
	.uleb128 0x1
	.byte	0x51
	.byte	0
.LVUS68:
	.uleb128 .LVU373
	.uleb128 .LVU389
.LLST68:
	.byte	0x8
	.quad	.LVL109
	.uleb128 .LVL113-.LVL109
	.uleb128 0x6
	.byte	0xa0
	.secrel32	.Ldebug_info0+2101
	.sleb128 0
	.byte	0
.LVUS69:
	.uleb128 .LVU375
	.uleb128 .LVU380
	.uleb128 .LVU380
	.uleb128 .LVU389
.LLST69:
	.byte	0x6
	.quad	.LVL109
	.byte	0x4
	.uleb128 .LVL109-.LVL109
	.uleb128 .LVL110-.LVL109
	.uleb128 0x1
	.byte	0x51
	.byte	0x4
	.uleb128 .LVL110-.LVL109
	.uleb128 .LVL113-.LVL109
	.uleb128 0x1
	.byte	0x50
	.byte	0
.LVUS71:
	.uleb128 .LVU393
	.uleb128 .LVU401
	.uleb128 .LVU426
	.uleb128 .LVU428
.LLST71:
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
.LVUS73:
	.uleb128 .LVU399
	.uleb128 .LVU401
	.uleb128 .LVU412
	.uleb128 .LVU421
	.uleb128 .LVU421
	.uleb128 .LVU423
	.uleb128 .LVU423
	.uleb128 .LVU424
.LLST73:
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
	.uleb128 .LVU163
	.uleb128 .LVU163
	.uleb128 .LVU178
	.uleb128 .LVU178
	.uleb128 .LVU181
	.uleb128 .LVU181
	.uleb128 0
.LLST36:
	.byte	0x6
	.quad	.LVL53
	.byte	0x4
	.uleb128 .LVL53-.LVL53
	.uleb128 .LVL54-1-.LVL53
	.uleb128 0x1
	.byte	0x52
	.byte	0x4
	.uleb128 .LVL54-1-.LVL53
	.uleb128 .LVL58-.LVL53
	.uleb128 0x1
	.byte	0x53
	.byte	0x4
	.uleb128 .LVL58-.LVL53
	.uleb128 .LVL61-.LVL53
	.uleb128 0x4
	.byte	0xa3
	.uleb128 0x1
	.byte	0x52
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL61-.LVL53
	.uleb128 .LFE33-.LVL53
	.uleb128 0x1
	.byte	0x53
	.byte	0
.LVUS37:
	.uleb128 0
	.uleb128 .LVU163
	.uleb128 .LVU163
	.uleb128 .LVU179
	.uleb128 .LVU179
	.uleb128 .LVU181
	.uleb128 .LVU181
	.uleb128 0
.LLST37:
	.byte	0x6
	.quad	.LVL53
	.byte	0x4
	.uleb128 .LVL53-.LVL53
	.uleb128 .LVL54-1-.LVL53
	.uleb128 0x1
	.byte	0x51
	.byte	0x4
	.uleb128 .LVL54-1-.LVL53
	.uleb128 .LVL59-.LVL53
	.uleb128 0x1
	.byte	0x54
	.byte	0x4
	.uleb128 .LVL59-.LVL53
	.uleb128 .LVL61-.LVL53
	.uleb128 0x4
	.byte	0xa3
	.uleb128 0x1
	.byte	0x51
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL61-.LVL53
	.uleb128 .LFE33-.LVL53
	.uleb128 0x1
	.byte	0x54
	.byte	0
.LVUS38:
	.uleb128 .LVU167
	.uleb128 .LVU169
	.uleb128 .LVU169
	.uleb128 .LVU180
	.uleb128 .LVU181
	.uleb128 0
.LLST38:
	.byte	0x6
	.quad	.LVL56
	.byte	0x4
	.uleb128 .LVL56-.LVL56
	.uleb128 .LVL57-1-.LVL56
	.uleb128 0x1
	.byte	0x50
	.byte	0x4
	.uleb128 .LVL57-1-.LVL56
	.uleb128 .LVL60-.LVL56
	.uleb128 0x1
	.byte	0x56
	.byte	0x4
	.uleb128 .LVL61-.LVL56
	.uleb128 .LFE33-.LVL56
	.uleb128 0x1
	.byte	0x56
	.byte	0
.LVUS34:
	.uleb128 0
	.uleb128 .LVU148
	.uleb128 .LVU148
	.uleb128 .LVU153
	.uleb128 .LVU153
	.uleb128 .LVU154
	.uleb128 .LVU154
	.uleb128 0
.LLST34:
	.byte	0x6
	.quad	.LVL45
	.byte	0x4
	.uleb128 .LVL45-.LVL45
	.uleb128 .LVL47-1-.LVL45
	.uleb128 0x1
	.byte	0x52
	.byte	0x4
	.uleb128 .LVL47-1-.LVL45
	.uleb128 .LVL51-.LVL45
	.uleb128 0x1
	.byte	0x53
	.byte	0x4
	.uleb128 .LVL51-.LVL45
	.uleb128 .LVL52-1-.LVL45
	.uleb128 0x1
	.byte	0x59
	.byte	0x4
	.uleb128 .LVL52-1-.LVL45
	.uleb128 .LFE32-.LVL45
	.uleb128 0x4
	.byte	0xa3
	.uleb128 0x1
	.byte	0x52
	.byte	0x9f
	.byte	0
.LVUS35:
	.uleb128 0
	.uleb128 .LVU147
	.uleb128 .LVU147
	.uleb128 .LVU148
	.uleb128 .LVU148
	.uleb128 0
.LLST35:
	.byte	0x6
	.quad	.LVL45
	.byte	0x4
	.uleb128 .LVL45-.LVL45
	.uleb128 .LVL46-.LVL45
	.uleb128 0x1
	.byte	0x51
	.byte	0x4
	.uleb128 .LVL46-.LVL45
	.uleb128 .LVL47-1-.LVL45
	.uleb128 0x1
	.byte	0x58
	.byte	0x4
	.uleb128 .LVL47-1-.LVL45
	.uleb128 .LFE32-.LVL45
	.uleb128 0x4
	.byte	0xa3
	.uleb128 0x1
	.byte	0x51
	.byte	0x9f
	.byte	0
.LVUS39:
	.uleb128 0
	.uleb128 .LVU197
	.uleb128 .LVU197
	.uleb128 0
.LLST39:
	.byte	0x6
	.quad	.LVL62
	.byte	0x4
	.uleb128 .LVL62-.LVL62
	.uleb128 .LVL64-.LVL62
	.uleb128 0x1
	.byte	0x52
	.byte	0x4
	.uleb128 .LVL64-.LVL62
	.uleb128 .LFE30-.LVL62
	.uleb128 0x4
	.byte	0xa3
	.uleb128 0x1
	.byte	0x52
	.byte	0x9f
	.byte	0
.LVUS40:
	.uleb128 0
	.uleb128 .LVU197
	.uleb128 .LVU197
	.uleb128 0
.LLST40:
	.byte	0x6
	.quad	.LVL62
	.byte	0x4
	.uleb128 .LVL62-.LVL62
	.uleb128 .LVL64-.LVL62
	.uleb128 0x1
	.byte	0x51
	.byte	0x4
	.uleb128 .LVL64-.LVL62
	.uleb128 .LFE30-.LVL62
	.uleb128 0x3
	.byte	0x7a
	.sleb128 1
	.byte	0x9f
	.byte	0
.LVUS41:
	.uleb128 0
	.uleb128 .LVU206
	.uleb128 .LVU206
	.uleb128 .LVU209
	.uleb128 .LVU209
	.uleb128 0
.LLST41:
	.byte	0x6
	.quad	.LVL62
	.byte	0x4
	.uleb128 .LVL62-.LVL62
	.uleb128 .LVL67-.LVL62
	.uleb128 0x1
	.byte	0x58
	.byte	0x4
	.uleb128 .LVL67-.LVL62
	.uleb128 .LVL68-.LVL62
	.uleb128 0x1
	.byte	0x50
	.byte	0x4
	.uleb128 .LVL68-.LVL62
	.uleb128 .LFE30-.LVL62
	.uleb128 0x1
	.byte	0x58
	.byte	0
.LVUS43:
	.uleb128 .LVU189
	.uleb128 .LVU197
	.uleb128 .LVU197
	.uleb128 .LVU240
	.uleb128 .LVU240
	.uleb128 .LVU241
	.uleb128 .LVU241
	.uleb128 .LVU242
	.uleb128 .LVU244
	.uleb128 0
.LLST43:
	.byte	0x6
	.quad	.LVL63
	.byte	0x4
	.uleb128 .LVL63-.LVL63
	.uleb128 .LVL64-.LVL63
	.uleb128 0x2
	.byte	0x31
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL64-.LVL63
	.uleb128 .LVL71-.LVL63
	.uleb128 0x1
	.byte	0x5b
	.byte	0x4
	.uleb128 .LVL71-.LVL63
	.uleb128 .LVL72-.LVL63
	.uleb128 0x3
	.byte	0x7b
	.sleb128 1
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL72-.LVL63
	.uleb128 .LVL73-.LVL63
	.uleb128 0x1
	.byte	0x5b
	.byte	0x4
	.uleb128 .LVL74-.LVL63
	.uleb128 .LFE30-.LVL63
	.uleb128 0x1
	.byte	0x5b
	.byte	0
.LVUS45:
	.uleb128 .LVU197
	.uleb128 .LVU201
	.uleb128 .LVU201
	.uleb128 .LVU236
	.uleb128 .LVU236
	.uleb128 .LVU238
	.uleb128 .LVU238
	.uleb128 .LVU242
	.uleb128 .LVU244
	.uleb128 0
.LLST45:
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
	.uleb128 .LVL69-.LVL64
	.uleb128 0x1
	.byte	0x51
	.byte	0x4
	.uleb128 .LVL69-.LVL64
	.uleb128 .LVL70-.LVL64
	.uleb128 0x3
	.byte	0x71
	.sleb128 -1
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL70-.LVL64
	.uleb128 .LVL73-.LVL64
	.uleb128 0x1
	.byte	0x51
	.byte	0x4
	.uleb128 .LVL74-.LVL64
	.uleb128 .LFE30-.LVL64
	.uleb128 0x1
	.byte	0x51
	.byte	0
.LVUS47:
	.uleb128 .LVU203
	.uleb128 .LVU242
	.uleb128 .LVU244
	.uleb128 0
.LLST47:
	.byte	0x6
	.quad	.LVL66
	.byte	0x4
	.uleb128 .LVL66-.LVL66
	.uleb128 .LVL73-.LVL66
	.uleb128 0x1
	.byte	0x61
	.byte	0x4
	.uleb128 .LVL74-.LVL66
	.uleb128 .LFE30-.LVL66
	.uleb128 0x1
	.byte	0x61
	.byte	0
.LVUS25:
	.uleb128 0
	.uleb128 .LVU121
	.uleb128 .LVU121
	.uleb128 .LVU122
	.uleb128 .LVU122
	.uleb128 .LVU139
	.uleb128 .LVU139
	.uleb128 0
.LLST25:
	.byte	0x6
	.quad	.LVL32
	.byte	0x4
	.uleb128 .LVL32-.LVL32
	.uleb128 .LVL34-.LVL32
	.uleb128 0x1
	.byte	0x52
	.byte	0x4
	.uleb128 .LVL34-.LVL32
	.uleb128 .LVL35-.LVL32
	.uleb128 0x1
	.byte	0x50
	.byte	0x4
	.uleb128 .LVL35-.LVL32
	.uleb128 .LVL44-.LVL32
	.uleb128 0x4
	.byte	0xa3
	.uleb128 0x1
	.byte	0x52
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL44-.LVL32
	.uleb128 .LFE29-.LVL32
	.uleb128 0x1
	.byte	0x50
	.byte	0
.LVUS26:
	.uleb128 0
	.uleb128 .LVU122
	.uleb128 .LVU122
	.uleb128 .LVU139
	.uleb128 .LVU139
	.uleb128 0
.LLST26:
	.byte	0x6
	.quad	.LVL32
	.byte	0x4
	.uleb128 .LVL32-.LVL32
	.uleb128 .LVL35-.LVL32
	.uleb128 0x1
	.byte	0x51
	.byte	0x4
	.uleb128 .LVL35-.LVL32
	.uleb128 .LVL44-.LVL32
	.uleb128 0x3
	.byte	0x78
	.sleb128 1
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL44-.LVL32
	.uleb128 .LFE29-.LVL32
	.uleb128 0x1
	.byte	0x51
	.byte	0
.LVUS27:
	.uleb128 .LVU113
	.uleb128 .LVU122
	.uleb128 .LVU122
	.uleb128 .LVU139
	.uleb128 .LVU139
	.uleb128 0
.LLST27:
	.byte	0x6
	.quad	.LVL33
	.byte	0x4
	.uleb128 .LVL33-.LVL33
	.uleb128 .LVL35-.LVL33
	.uleb128 0x6
	.byte	0x9e
	.uleb128 0x4
	.long	0
	.byte	0x4
	.uleb128 .LVL35-.LVL33
	.uleb128 .LVL44-.LVL33
	.uleb128 0x1
	.byte	0x61
	.byte	0x4
	.uleb128 .LVL44-.LVL33
	.uleb128 .LFE29-.LVL33
	.uleb128 0x6
	.byte	0x9e
	.uleb128 0x4
	.long	0
	.byte	0
.LVUS29:
	.uleb128 .LVU113
	.uleb128 .LVU122
	.uleb128 .LVU122
	.uleb128 .LVU136
	.uleb128 .LVU136
	.uleb128 .LVU137
	.uleb128 .LVU137
	.uleb128 .LVU139
	.uleb128 .LVU139
	.uleb128 0
.LLST29:
	.byte	0x6
	.quad	.LVL33
	.byte	0x4
	.uleb128 .LVL33-.LVL33
	.uleb128 .LVL35-.LVL33
	.uleb128 0x2
	.byte	0x31
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL35-.LVL33
	.uleb128 .LVL42-.LVL33
	.uleb128 0x1
	.byte	0x59
	.byte	0x4
	.uleb128 .LVL42-.LVL33
	.uleb128 .LVL43-.LVL33
	.uleb128 0x3
	.byte	0x79
	.sleb128 1
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL43-.LVL33
	.uleb128 .LVL44-.LVL33
	.uleb128 0x1
	.byte	0x59
	.byte	0x4
	.uleb128 .LVL44-.LVL33
	.uleb128 .LFE29-.LVL33
	.uleb128 0x2
	.byte	0x31
	.byte	0x9f
	.byte	0
.LVUS31:
	.uleb128 .LVU122
	.uleb128 .LVU126
	.uleb128 .LVU127
	.uleb128 .LVU131
	.uleb128 .LVU131
	.uleb128 .LVU134
	.uleb128 .LVU134
	.uleb128 .LVU139
.LLST31:
	.byte	0x6
	.quad	.LVL35
	.byte	0x4
	.uleb128 .LVL35-.LVL35
	.uleb128 .LVL36-.LVL35
	.uleb128 0x2
	.byte	0x31
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL37-.LVL35
	.uleb128 .LVL39-.LVL35
	.uleb128 0x1
	.byte	0x50
	.byte	0x4
	.uleb128 .LVL39-.LVL35
	.uleb128 .LVL41-.LVL35
	.uleb128 0x3
	.byte	0x70
	.sleb128 -1
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL41-.LVL35
	.uleb128 .LVL44-.LVL35
	.uleb128 0x1
	.byte	0x50
	.byte	0
.LVUS33:
	.uleb128 .LVU129
	.uleb128 .LVU132
.LLST33:
	.byte	0x8
	.quad	.LVL38
	.uleb128 .LVL40-.LVL38
	.uleb128 0x1
	.byte	0x62
	.byte	0
.LVUS18:
	.uleb128 0
	.uleb128 .LVU88
	.uleb128 .LVU88
	.uleb128 .LVU89
	.uleb128 .LVU89
	.uleb128 .LVU105
	.uleb128 .LVU105
	.uleb128 0
.LLST18:
	.byte	0x6
	.quad	.LVL21
	.byte	0x4
	.uleb128 .LVL21-.LVL21
	.uleb128 .LVL23-.LVL21
	.uleb128 0x1
	.byte	0x52
	.byte	0x4
	.uleb128 .LVL23-.LVL21
	.uleb128 .LVL24-.LVL21
	.uleb128 0x1
	.byte	0x50
	.byte	0x4
	.uleb128 .LVL24-.LVL21
	.uleb128 .LVL31-.LVL21
	.uleb128 0x4
	.byte	0xa3
	.uleb128 0x1
	.byte	0x52
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL31-.LVL21
	.uleb128 .LFE28-.LVL21
	.uleb128 0x1
	.byte	0x50
	.byte	0
.LVUS19:
	.uleb128 0
	.uleb128 .LVU89
	.uleb128 .LVU89
	.uleb128 .LVU105
	.uleb128 .LVU105
	.uleb128 0
.LLST19:
	.byte	0x6
	.quad	.LVL21
	.byte	0x4
	.uleb128 .LVL21-.LVL21
	.uleb128 .LVL24-.LVL21
	.uleb128 0x1
	.byte	0x51
	.byte	0x4
	.uleb128 .LVL24-.LVL21
	.uleb128 .LVL31-.LVL21
	.uleb128 0x3
	.byte	0x78
	.sleb128 1
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL31-.LVL21
	.uleb128 .LFE28-.LVL21
	.uleb128 0x1
	.byte	0x51
	.byte	0
.LVUS20:
	.uleb128 .LVU80
	.uleb128 .LVU89
	.uleb128 .LVU89
	.uleb128 .LVU105
	.uleb128 .LVU105
	.uleb128 0
.LLST20:
	.byte	0x6
	.quad	.LVL22
	.byte	0x4
	.uleb128 .LVL22-.LVL22
	.uleb128 .LVL24-.LVL22
	.uleb128 0xa
	.byte	0x9e
	.uleb128 0x8
	.long	0
	.long	0
	.byte	0x4
	.uleb128 .LVL24-.LVL22
	.uleb128 .LVL31-.LVL22
	.uleb128 0x1
	.byte	0x61
	.byte	0x4
	.uleb128 .LVL31-.LVL22
	.uleb128 .LFE28-.LVL22
	.uleb128 0xa
	.byte	0x9e
	.uleb128 0x8
	.long	0
	.long	0
	.byte	0
.LVUS22:
	.uleb128 .LVU80
	.uleb128 .LVU89
	.uleb128 .LVU89
	.uleb128 .LVU102
	.uleb128 .LVU102
	.uleb128 .LVU103
	.uleb128 .LVU103
	.uleb128 .LVU105
	.uleb128 .LVU105
	.uleb128 0
.LLST22:
	.byte	0x6
	.quad	.LVL22
	.byte	0x4
	.uleb128 .LVL22-.LVL22
	.uleb128 .LVL24-.LVL22
	.uleb128 0x2
	.byte	0x31
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL24-.LVL22
	.uleb128 .LVL29-.LVL22
	.uleb128 0x1
	.byte	0x59
	.byte	0x4
	.uleb128 .LVL29-.LVL22
	.uleb128 .LVL30-.LVL22
	.uleb128 0x3
	.byte	0x79
	.sleb128 1
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL30-.LVL22
	.uleb128 .LVL31-.LVL22
	.uleb128 0x1
	.byte	0x59
	.byte	0x4
	.uleb128 .LVL31-.LVL22
	.uleb128 .LFE28-.LVL22
	.uleb128 0x2
	.byte	0x31
	.byte	0x9f
	.byte	0
.LVUS24:
	.uleb128 .LVU89
	.uleb128 .LVU92
	.uleb128 .LVU93
	.uleb128 .LVU96
	.uleb128 .LVU96
	.uleb128 .LVU100
	.uleb128 .LVU100
	.uleb128 .LVU105
.LLST24:
	.byte	0x6
	.quad	.LVL24
	.byte	0x4
	.uleb128 .LVL24-.LVL24
	.uleb128 .LVL25-.LVL24
	.uleb128 0x2
	.byte	0x31
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL26-.LVL24
	.uleb128 .LVL27-.LVL24
	.uleb128 0x1
	.byte	0x50
	.byte	0x4
	.uleb128 .LVL27-.LVL24
	.uleb128 .LVL28-.LVL24
	.uleb128 0x3
	.byte	0x70
	.sleb128 -1
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL28-.LVL24
	.uleb128 .LVL31-.LVL24
	.uleb128 0x1
	.byte	0x50
	.byte	0
.LVUS0:
	.uleb128 0
	.uleb128 .LVU13
	.uleb128 .LVU13
	.uleb128 .LVU14
	.uleb128 .LVU14
	.uleb128 0
.LLST0:
	.byte	0x6
	.quad	.LVL0
	.byte	0x4
	.uleb128 .LVL0-.LVL0
	.uleb128 .LVL3-.LVL0
	.uleb128 0x1
	.byte	0x52
	.byte	0x4
	.uleb128 .LVL3-.LVL0
	.uleb128 .LVL4-.LVL0
	.uleb128 0x1
	.byte	0x5a
	.byte	0x4
	.uleb128 .LVL4-.LVL0
	.uleb128 .LFE27-.LVL0
	.uleb128 0x4
	.byte	0xa3
	.uleb128 0x1
	.byte	0x52
	.byte	0x9f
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
	.uleb128 .LVU14
	.uleb128 .LVU14
	.uleb128 0
.LLST2:
	.byte	0x6
	.quad	.LVL0
	.byte	0x4
	.uleb128 .LVL0-.LVL0
	.uleb128 .LVL4-.LVL0
	.uleb128 0x1
	.byte	0x58
	.byte	0x4
	.uleb128 .LVL4-.LVL0
	.uleb128 .LFE27-.LVL0
	.uleb128 0x4
	.byte	0xa3
	.uleb128 0x1
	.byte	0x58
	.byte	0x9f
	.byte	0
.LVUS3:
	.uleb128 0
	.uleb128 .LVU10
	.uleb128 .LVU10
	.uleb128 .LVU74
	.uleb128 .LVU74
	.uleb128 0
.LLST3:
	.byte	0x6
	.quad	.LVL0
	.byte	0x4
	.uleb128 .LVL0-.LVL0
	.uleb128 .LVL2-.LVL0
	.uleb128 0x1
	.byte	0x59
	.byte	0x4
	.uleb128 .LVL2-.LVL0
	.uleb128 .LVL20-.LVL0
	.uleb128 0x3
	.byte	0x7c
	.sleb128 1
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL20-.LVL0
	.uleb128 .LFE27-.LVL0
	.uleb128 0x4
	.byte	0xa3
	.uleb128 0x1
	.byte	0x59
	.byte	0x9f
	.byte	0
.LVUS4:
	.uleb128 .LVU4
	.uleb128 .LVU14
	.uleb128 .LVU14
	.uleb128 .LVU72
.LLST4:
	.byte	0x6
	.quad	.LVL1
	.byte	0x4
	.uleb128 .LVL1-.LVL1
	.uleb128 .LVL4-.LVL1
	.uleb128 0x2
	.byte	0x31
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL4-.LVL1
	.uleb128 .LVL19-.LVL1
	.uleb128 0x1
	.byte	0x56
	.byte	0
.LVUS6:
	.uleb128 .LVU14
	.uleb128 .LVU17
	.uleb128 .LVU17
	.uleb128 .LVU68
	.uleb128 .LVU68
	.uleb128 .LVU69
	.uleb128 .LVU69
	.uleb128 .LVU72
.LLST6:
	.byte	0x6
	.quad	.LVL4
	.byte	0x4
	.uleb128 .LVL4-.LVL4
	.uleb128 .LVL5-.LVL4
	.uleb128 0x2
	.byte	0x31
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL5-.LVL4
	.uleb128 .LVL16-.LVL4
	.uleb128 0x1
	.byte	0x50
	.byte	0x4
	.uleb128 .LVL16-.LVL4
	.uleb128 .LVL17-.LVL4
	.uleb128 0x3
	.byte	0x70
	.sleb128 1
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL17-.LVL4
	.uleb128 .LVL19-.LVL4
	.uleb128 0x1
	.byte	0x50
	.byte	0
.LVUS8:
	.uleb128 .LVU22
	.uleb128 .LVU72
.LLST8:
	.byte	0x8
	.quad	.LVL6
	.uleb128 .LVL19-.LVL6
	.uleb128 0x1
	.byte	0x69
	.byte	0
.LVUS9:
	.uleb128 .LVU26
	.uleb128 .LVU44
.LLST9:
	.byte	0x8
	.quad	.LVL7
	.uleb128 .LVL11-.LVL7
	.uleb128 0x1
	.byte	0x6a
	.byte	0
.LVUS10:
	.uleb128 .LVU30
	.uleb128 .LVU48
.LLST10:
	.byte	0x8
	.quad	.LVL8
	.uleb128 .LVL13-.LVL8
	.uleb128 0x1
	.byte	0x67
	.byte	0
.LVUS11:
	.uleb128 .LVU34
	.uleb128 .LVU49
.LLST11:
	.byte	0x8
	.quad	.LVL9
	.uleb128 .LVL14-.LVL9
	.uleb128 0x1
	.byte	0x63
	.byte	0
.LVUS12:
	.uleb128 .LVU38
	.uleb128 .LVU50
.LLST12:
	.byte	0x8
	.quad	.LVL10
	.uleb128 .LVL15-.LVL10
	.uleb128 0x1
	.byte	0x62
	.byte	0
.LVUS13:
	.uleb128 .LVU39
	.uleb128 .LVU44
.LLST13:
	.byte	0x8
	.quad	.LVL10
	.uleb128 .LVL11-.LVL10
	.uleb128 0x10
	.byte	0xa5
	.uleb128 0x1a
	.uleb128 0x6a
	.byte	0xa5
	.uleb128 0x19
	.uleb128 0x6a
	.byte	0x22
	.byte	0xa4
	.uleb128 0x6a
	.byte	0x4
	.long	0x3f000000
	.byte	0x1e
	.byte	0x9f
	.byte	0
.LVUS14:
	.uleb128 .LVU40
	.uleb128 .LVU48
.LLST14:
	.byte	0x8
	.quad	.LVL10
	.uleb128 .LVL13-.LVL10
	.uleb128 0x10
	.byte	0xa5
	.uleb128 0x17
	.uleb128 0x6a
	.byte	0xa5
	.uleb128 0x19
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
	.uleb128 .LVU41
	.uleb128 .LVU49
.LLST15:
	.byte	0x8
	.quad	.LVL10
	.uleb128 .LVL14-.LVL10
	.uleb128 0x10
	.byte	0xa5
	.uleb128 0x13
	.uleb128 0x6a
	.byte	0xa5
	.uleb128 0x19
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
	.uleb128 .LVU42
	.uleb128 .LVU50
.LLST16:
	.byte	0x8
	.quad	.LVL10
	.uleb128 .LVL15-.LVL10
	.uleb128 0x10
	.byte	0xa5
	.uleb128 0x12
	.uleb128 0x6a
	.byte	0xa5
	.uleb128 0x19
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
	.uleb128 .LVU45
	.uleb128 .LVU72
.LLST17:
	.byte	0x8
	.quad	.LVL12
	.uleb128 .LVL19-.LVL12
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
.LLRL5:
	.byte	0x5
	.quad	.LBB6
	.byte	0x4
	.uleb128 .LBB6-.LBB6
	.uleb128 .LBE6-.LBB6
	.byte	0x4
	.uleb128 .LBB10-.LBB6
	.uleb128 .LBE10-.LBB6
	.byte	0x4
	.uleb128 .LBB11-.LBB6
	.uleb128 .LBE11-.LBB6
	.byte	0
.LLRL7:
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
	.byte	0
.LLRL21:
	.byte	0x5
	.quad	.LBB12
	.byte	0x4
	.uleb128 .LBB12-.LBB12
	.uleb128 .LBE12-.LBB12
	.byte	0x4
	.uleb128 .LBB16-.LBB12
	.uleb128 .LBE16-.LBB12
	.byte	0x4
	.uleb128 .LBB17-.LBB12
	.uleb128 .LBE17-.LBB12
	.byte	0x4
	.uleb128 .LBB18-.LBB12
	.uleb128 .LBE18-.LBB12
	.byte	0
.LLRL23:
	.byte	0x5
	.quad	.LBB13
	.byte	0x4
	.uleb128 .LBB13-.LBB13
	.uleb128 .LBE13-.LBB13
	.byte	0x4
	.uleb128 .LBB14-.LBB13
	.uleb128 .LBE14-.LBB13
	.byte	0x4
	.uleb128 .LBB15-.LBB13
	.uleb128 .LBE15-.LBB13
	.byte	0
.LLRL28:
	.byte	0x5
	.quad	.LBB19
	.byte	0x4
	.uleb128 .LBB19-.LBB19
	.uleb128 .LBE19-.LBB19
	.byte	0x4
	.uleb128 .LBB26-.LBB19
	.uleb128 .LBE26-.LBB19
	.byte	0x4
	.uleb128 .LBB27-.LBB19
	.uleb128 .LBE27-.LBB19
	.byte	0x4
	.uleb128 .LBB28-.LBB19
	.uleb128 .LBE28-.LBB19
	.byte	0
.LLRL30:
	.byte	0x5
	.quad	.LBB20
	.byte	0x4
	.uleb128 .LBB20-.LBB20
	.uleb128 .LBE20-.LBB20
	.byte	0x4
	.uleb128 .LBB24-.LBB20
	.uleb128 .LBE24-.LBB20
	.byte	0x4
	.uleb128 .LBB25-.LBB20
	.uleb128 .LBE25-.LBB20
	.byte	0
.LLRL32:
	.byte	0x5
	.quad	.LBB21
	.byte	0x4
	.uleb128 .LBB21-.LBB21
	.uleb128 .LBE21-.LBB21
	.byte	0x4
	.uleb128 .LBB22-.LBB21
	.uleb128 .LBE22-.LBB21
	.byte	0x4
	.uleb128 .LBB23-.LBB21
	.uleb128 .LBE23-.LBB21
	.byte	0
.LLRL42:
	.byte	0x5
	.quad	.LBB29
	.byte	0x4
	.uleb128 .LBB29-.LBB29
	.uleb128 .LBE29-.LBB29
	.byte	0x4
	.uleb128 .LBB37-.LBB29
	.uleb128 .LBE37-.LBB29
	.byte	0x4
	.uleb128 .LBB38-.LBB29
	.uleb128 .LBE38-.LBB29
	.byte	0x4
	.uleb128 .LBB39-.LBB29
	.uleb128 .LBE39-.LBB29
	.byte	0
.LLRL44:
	.byte	0x5
	.quad	.LBB30
	.byte	0x4
	.uleb128 .LBB30-.LBB30
	.uleb128 .LBE30-.LBB30
	.byte	0x4
	.uleb128 .LBB35-.LBB30
	.uleb128 .LBE35-.LBB30
	.byte	0x4
	.uleb128 .LBB36-.LBB30
	.uleb128 .LBE36-.LBB30
	.byte	0
.LLRL46:
	.byte	0x5
	.quad	.LBB31
	.byte	0x4
	.uleb128 .LBB31-.LBB31
	.uleb128 .LBE31-.LBB31
	.byte	0x4
	.uleb128 .LBB32-.LBB31
	.uleb128 .LBE32-.LBB31
	.byte	0x4
	.uleb128 .LBB33-.LBB31
	.uleb128 .LBE33-.LBB31
	.byte	0x4
	.uleb128 .LBB34-.LBB31
	.uleb128 .LBE34-.LBB31
	.byte	0
.LLRL57:
	.byte	0x5
	.quad	.LBB58
	.byte	0x4
	.uleb128 .LBB58-.LBB58
	.uleb128 .LBE58-.LBB58
	.byte	0x4
	.uleb128 .LBB69-.LBB58
	.uleb128 .LBE69-.LBB58
	.byte	0x4
	.uleb128 .LBB70-.LBB58
	.uleb128 .LBE70-.LBB58
	.byte	0x4
	.uleb128 .LBB95-.LBB58
	.uleb128 .LBE95-.LBB58
	.byte	0x4
	.uleb128 .LBB96-.LBB58
	.uleb128 .LBE96-.LBB58
	.byte	0x4
	.uleb128 .LBB97-.LBB58
	.uleb128 .LBE97-.LBB58
	.byte	0
.LLRL63:
	.byte	0x5
	.quad	.LBB60
	.byte	0x4
	.uleb128 .LBB60-.LBB60
	.uleb128 .LBE60-.LBB60
	.byte	0x4
	.uleb128 .LBB61-.LBB60
	.uleb128 .LBE61-.LBB60
	.byte	0x4
	.uleb128 .LBB62-.LBB60
	.uleb128 .LBE62-.LBB60
	.byte	0x4
	.uleb128 .LBB63-.LBB60
	.uleb128 .LBE63-.LBB60
	.byte	0
.LLRL65:
	.byte	0x5
	.quad	.LBB71
	.byte	0x4
	.uleb128 .LBB71-.LBB71
	.uleb128 .LBE71-.LBB71
	.byte	0x4
	.uleb128 .LBB84-.LBB71
	.uleb128 .LBE84-.LBB71
	.byte	0
.LLRL67:
	.byte	0x5
	.quad	.LBB74
	.byte	0x4
	.uleb128 .LBB74-.LBB74
	.uleb128 .LBE74-.LBB74
	.byte	0x4
	.uleb128 .LBB77-.LBB74
	.uleb128 .LBE77-.LBB74
	.byte	0
.LLRL70:
	.byte	0x5
	.quad	.LBB79
	.byte	0x4
	.uleb128 .LBB79-.LBB79
	.uleb128 .LBE79-.LBB79
	.byte	0x4
	.uleb128 .LBB85-.LBB79
	.uleb128 .LBE85-.LBB79
	.byte	0
.LLRL72:
	.byte	0x5
	.quad	.LBB81
	.byte	0x4
	.uleb128 .LBB81-.LBB81
	.uleb128 .LBE81-.LBB81
	.byte	0x4
	.uleb128 .LBB82-.LBB81
	.uleb128 .LBE82-.LBB81
	.byte	0
.LLRL74:
	.byte	0x5
	.quad	.LBB86
	.byte	0x4
	.uleb128 .LBB86-.LBB86
	.uleb128 .LBE86-.LBB86
	.byte	0x4
	.uleb128 .LBB94-.LBB86
	.uleb128 .LBE94-.LBB86
	.byte	0
.LLRL76:
	.byte	0x5
	.quad	.LBB87
	.byte	0x4
	.uleb128 .LBB87-.LBB87
	.uleb128 .LBE87-.LBB87
	.byte	0x4
	.uleb128 .LBB93-.LBB87
	.uleb128 .LBE93-.LBB87
	.byte	0
.LLRL78:
	.byte	0x5
	.quad	.LBB88
	.byte	0x4
	.uleb128 .LBB88-.LBB88
	.uleb128 .LBE88-.LBB88
	.byte	0x4
	.uleb128 .LBB92-.LBB88
	.uleb128 .LBE92-.LBB88
	.byte	0
.LLRL83:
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
	.ascii "steps/v3_row_step.c\0"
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
