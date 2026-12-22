Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797974483;
	b=jKtUiqQn7QLld4JI9olQO2sXD0oZPzRLM8GDJYz38ilFK4yIzPXwrKXLmH6uJ1vdQeQ4
	 F04QquVK9vDilKtl0lDZNfPG8GiWDdJTu67ovTzmZKHZip9lxPfbZgBVrvm1HVf6H3sQy
	 GG0Mbk6aKeDTWRJCyHn1ygtmjalDQhxu+QIZl7JvXFbaip8MnkMiSZOgK05PcMSZhE1YN
	 o4LERWj2aiY1Ot3nJ6infau7K5y3bacdCKW762rTXe7S3HClqOtrDE6EEZAuoWU6QoX7O
	 NfLobjLQ/P8BhjukkAKmotJZRf9Vs4kC7j7NnsrLfRKKeqRkRW3dd60urEoTc9nxlaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797974483;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=IdFSo6JzzG9qQGdtD5ihKLoQ40g+bsnor4ELUYyg40E=;
	b=ue+oQNpomPnD1cPsmKx6A9kEaxo1pjBCWoGrn/UoR7K5BU2ExjSJzWhpWdLwZZXmFXRv
	 nSE7FkQ92E5StJeqFZadIYCmh/53ZaFlCuX35qOxxNy8QLS8vrN2PAsWVug5gQR+6fyU+
	 IJK1xDTzSXiadyCohed5AjzacLHWbEDLPV7aT4m2RaHOTMo4pJFUBNXoxOpFAXEQFrPav
	 8knfTXiimAkISU/WmiT2x/sCqrvEteARV8Fmghhhb4CLchiloadf4wFSYhqp2xW86pAGk
	 nu8doEryd6tv90YY4upfvtfKMdux9ETvgqaR20BRs9VBn5RctnOK4sr2P7z+cNHdb+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mBY2jjSW;
	arc=none smtp.remote-ip=209.85.222.179
Received: from mail-qk1-f179.google.com (mail-qk1-f179.google.com [209.85.222.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10D75606A33A
	for <linux-parisc@vger.kernel.org>; Tue, 22 Dec 2026 21:21:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10D75606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mBY2jjSW
Received: by mail-qk1-f179.google.com with SMTP id af79cd13be357-952643d2dffso140961285a.3
        for <linux-parisc@vger.kernel.org>; Tue, 22 Dec 2026 13:21:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797974482; x=1798579282; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IdFSo6JzzG9qQGdtD5ihKLoQ40g+bsnor4ELUYyg40E=;
        b=mBY2jjSWvMIY3IGnwctRbNivSsOlU4zXQ5kbXO04KSDUsvJSVdFS0QO4mSSyq21Qkc
         lGX8hm2v+eW8dWolfukO5lNlPX0hTZLQDqXxptJLErTdZEhbblQwYesjvl0x+/MgLSmn
         77b+Gbgck/Unnw/tEgTGS9kDxT7A1PRRFvzZmLsFMCp37+N1So3VaaDLtXXfycuFaQEr
         rmbzMTNLEfiqlIu+mkjFGpgpukd5Do5YAjulT6OZCHVcf4ZNZJv1OY6WShWdE6BZOmZ8
         X9reMYyMjPNUCUzHtRi7x2ETJe7L0mE8iYUmkDdxlWUWgchStQi+xF9tQJL3IUm15C97
         ycrw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797974482; x=1798579282;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IdFSo6JzzG9qQGdtD5ihKLoQ40g+bsnor4ELUYyg40E=;
        b=HZxLM0u3G1JHq0nxp1x89mRpoTwKPYY6bYQBM80yXHnVjL1SbCfTXCP6Y0NgkD9In0
         6vFz+nmYOIqkJWx4wnQVe6sOh27Phknz/lVH8biOgPnRVF1j7VBLK626bu4Alf85KXsC
         zsSz0/vKKLwSBgDPTd5Jpy2P4Ox+Y5z10xVmckBWbqaH4YJIaUxnt6h/tAZOu2NfBdwU
         btytY5R2OnFcqnIGzNvyTBInD0F8cL0BRYcS5I3P/5K9UarBzrF3/+0qSzn3Jz+8QmGT
         n0kpleANVTOSiHBUTAVKE6NsxqY6Egs6kbBNlTRLqKncL/n728gNn8wla5kEUIUOKmWX
         3Z6Q==
X-Forwarded-Encrypted: i=1; AL+hErG+5DrdcQeCu3w4Pno4QKZqIWY2F5mDQh6ABg7mSQUzQ/rB8USFJA8fwNWfGavHD6eG6afs6/0RNyMxHa0=@vger.kernel.org
X-Gm-Message-State: AB4q+uGmzWFqo1lzgxHB4RiOmNOhlxok/KWNSTl2eDozjoL/N7oDryOZ
	Q29TtuCGDFWZbdYugYaMJf/M8ld77xpTrVwucAoBnTp9LpTnzSOljVOn
X-Gm-Gg: AZFdTZc0I5b+V9VPrdq2q4BNxjeDL7Ioe/bX+W+mLEDx/Os1hNCVKY5Md32N4ZAgFvO
	QBdSwFrXUkwyJulX+WAWdjBfI/3kSyMBIG3BSb7z31kDYZDMMFfvRxJjn2UHzSMq+olWV/q2CHU
	RpOAMh/BSCxR/1E0O9a+26zFIV+O8uzoOxowOh3ITyTwzzY6YJ36qTbPao8+VylbFASIN7XCFYS
	uOvbAA5EBRgpY9tS15LJHrVILyXCAtys9uCTQnxCkJrmDn9Qmxz0fuNn4Ph5JON5LnT8jL2KVWb
	jdUf96BMXchjawhDUt3ILrFGALVyYVISAhnw7a4C2/sZeUnTd+QyrRiLrcHjp00Q3PksL8/tgI4
	7KZ68WGB5SbMDxJ1yRQIDBn77Gtr3M5C4lbP18GNJK1pyqTWaRSaNHkMDiS9eOL2ZxSt8jNYKTQ
	CO4SNYeayBUWewH1Lb13bdv0SNwacakVNylMYXpq0NzlJUHGlTgCq2wO6kqrwv571MWCTSBitTr
	VPHMt9CxvbNwD4m0uyLB8wA5cUBEXiA+ofecdxd/idlhrzqVOzTTizeJx4xBV9nzFt/lJXXl3FG
	AAa0MqsJ2JO8I9y3b5Gfd/alzR8U2y7/7CmffMHIj426wRttP1N1VA==
X-Received: by 2002:a05:620a:c41:b0:947:8018:978e with SMTP id af79cd13be357-956292640e6mr566238485a.6.1797974482075;
        Tue, 22 Dec 2026 13:21:22 -0800 (PST)
Received: from [127.0.1.1] ([187.15.141.23])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951dfa050d1sm919120785a.27.2026.12.22.13.21.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 13:21:21 -0800 (PST)
From: Nicholas Dudar <main.kalliope@gmail.com>
Date: Tue, 22 Dec 2026 16:21:03 -0500
Subject: [PATCH RESEND bpf-next 2/2] bpf, parisc: Add support for BPF_MOVSX
 in the parisc32 JIT
X-Mailing-List: linux-parisc@vger.kernel.org
List-Id: <linux-parisc.vger.kernel.org>
List-Post: <mailto:linux-parisc@vger.kernel.org>
List-Help: <mailto:linux-parisc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-parisc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-parisc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-parisc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261222-parisc_bpf_jit_movsx_20261112-v1-2-6ac19397562b@gmail.com>
References: <20261222-parisc_bpf_jit_movsx_20261112-v1-0-6ac19397562b@gmail.com>
In-Reply-To: <20261222-parisc_bpf_jit_movsx_20261112-v1-0-6ac19397562b@gmail.com>
To: Alexei Starovoitov <ast@kernel.org>, 
 Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>, 
 Eduard Zingerman <eddyz87@gmail.com>, 
 Kumar Kartikeya Dwivedi <memxor@gmail.com>, 
 "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, 
 Helge Deller <deller@gmx.de>
Cc: Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, 
 Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
 Emil Tsalapatis <emil@etsalapatis.com>, 
 Ihor Solodrai <ihor.solodrai@linux.dev>, bpf@vger.kernel.org, 
 linux-parisc@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Nicholas Dudar <main.kalliope@gmail.com>
X-Mailer: b4 0.16.0

RFC9669 defines BPF_MOV | BPF_X with an offset of 8, 16 or 32 as a
sign-extending move, dst = (s8,s16,s32)src. The parisc32 JIT handles it
like an ordinary register move, so r0 = (s8)r0 with 0x80 gives 128
instead of -128.

Add emit_movsx_r(). It sign-extends the low 8 or 16 bits of the source
low word with extrw,s, or copies the low word for a 32-bit extension,
and fills the high word with the sign for ALU64. For ALU32,
bpf_put_reg32() zeroes the high word unless the verifier inserts the
zero extension.

Under QEMU on a 32-bit kernel, with test_progs built as a static 32-bit
binary with jit_insns only:

  # ./test_progs -t jit_insns -w 0
  [...]
  #201/33  jit_insns/movsx:OK
  [...]
  Summary: 0/40 PASSED, 0 SKIPPED, 2/12 FAILED

Without this change jit_insns/movsx fails as well. The 12 failures left
fail without this change too.

Signed-off-by: Nicholas Dudar <main.kalliope@gmail.com>
---
 arch/parisc/net/bpf_jit_comp32.c | 41 +++++++++++++++++++++++++++++++++++++++-
 1 file changed, 40 insertions(+), 1 deletion(-)

diff --git a/arch/parisc/net/bpf_jit_comp32.c b/arch/parisc/net/bpf_jit_comp32.c
index eea0a34a3bfe..9cfbff3e58bb 100644
--- a/arch/parisc/net/bpf_jit_comp32.c
+++ b/arch/parisc/net/bpf_jit_comp32.c
@@ -705,6 +705,35 @@ static void emit_alu_r32(const s8 *dst, const s8 *src,
 	bpf_put_reg32(dst, rd, ctx);
 }
 
+/* dst = sign_extend(src, width) */
+static void emit_movsx_r(const s8 *dst, const s8 *src,
+			 struct hppa_jit_context *ctx, u8 width, bool is64)
+{
+	const s8 *tmp1 = regmap[TMP_REG_1];
+	const s8 *tmp2 = regmap[TMP_REG_2];
+	const s8 *rs = bpf_get_reg32(src, tmp2, ctx);
+	const s8 *rd;
+
+	if (is64)
+		rd = bpf_get_reg64_ref(dst, tmp1, false, ctx);
+	else
+		rd = bpf_get_reg32_ref(dst, tmp1, ctx);
+
+	/* Low word: sign-extend the field, or copy it for a 32-bit extension */
+	if (width == 32)
+		emit_hppa_copy(lo(rs), lo(rd), ctx);
+	else
+		emit(hppa_extrws(lo(rs), 31, 32 - width, lo(rd)), ctx);
+
+	if (is64) {
+		/* High word: copies of the sign bit */
+		emit(hppa_extrws(lo(rd), 0, 31, hi(rd)), ctx);
+		bpf_put_reg64(dst, rd, ctx);
+	} else {
+		bpf_put_reg32(dst, rd, ctx);
+	}
+}
+
 static int emit_branch_r64(const s8 *src1, const s8 *src2, s32 paoff,
 			   struct hppa_jit_context *ctx, const u8 op)
 {
@@ -1145,7 +1174,12 @@ int bpf_jit_emit_insn(const struct bpf_insn *insn, struct hppa_jit_context *ctx,
 	switch (code) {
 	/* dst = src */
 	case BPF_ALU64 | BPF_MOV | BPF_X:
-
+		if (off == 8 || off == 16 || off == 32) {
+			/* Sign-extending mov: dst = (s8,s16,s32)src */
+			emit_movsx_r(dst, src, ctx, off, true);
+			break;
+		}
+		fallthrough;
 	case BPF_ALU64 | BPF_ADD | BPF_X:
 	case BPF_ALU64 | BPF_ADD | BPF_K:
 
@@ -1196,6 +1230,11 @@ int bpf_jit_emit_insn(const struct bpf_insn *insn, struct hppa_jit_context *ctx,
 			emit_zext64(dst, ctx);
 			break;
 		}
+		if (off == 8 || off == 16) {
+			/* Sign-extending mov32: dst = (s8,s16)src */
+			emit_movsx_r(dst, src, ctx, off, false);
+			break;
+		}
 		fallthrough;
 	/* dst = dst OP src */
 	case BPF_ALU | BPF_ADD | BPF_X:

-- 
2.53.0

