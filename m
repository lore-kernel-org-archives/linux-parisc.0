Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797974481;
	b=fgZQ4f4aZJ5BCuDBRJuufXYo+mqBkz5qnOrhf5ZZMm77lxooJkOI1LiaU6WF3i67oCwN
	 pC7QPxeBJgCIEFt05BDcBFMsxItXD4Asa5HE6Hdmihmb2wPW5oz/aWS3nsGl18ZPs6ddS
	 ZZ9oWrks4QSsyhs0yM6Zt0DxfBVYxjNnGluOV2HAxdU9VgH3wQxwcB1mtzOI80QnxFiL6
	 nmVmXeVmFEDcozHjVdDElwJG/khFm7kt0m+ykl0yInXdVQc0oPBIyoAA8raHmNRHuO/I4
	 +x4mPV4yqEoZDaUsqaAJpu3MH2UU6MWJziPHLitU4cFIWmnARal9WC70PqiXUK+Aylw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797974481;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=jAiN1wsoSl5iEsunvD1hICWAFwkCWgqT3J/Jr+Riq9M=;
	b=TUnSNcnHJC9HF2uMSbVYk0bgRGkWNmy/02TUKbgLZW9pwKBuni7Zz5FG/abhfNr5yqI9
	 GojQA5pJjVZFyZvxse+t0Aem9hMXvaaQVWZ0WcMPRRPqPrSt9zq6RWPdJy0thwtXPXnKU
	 swt1yY1qThrtGqsiPjI2lQFrtePjPQngAf8Ld11AfMluZWxrKuDRpHAxoRnWQyNNRLUp5
	 ECcp9brN4lK3gTak3bZVcnqj3uSUErJCRAUr9l5EQGt388GvVAuy3WqMm1EcXTaruCUQC
	 BaP/oGN2/AzVeGqrkd7u+e4hUBNDPzaEwFGTlRm1HEJycbkr3A6+YLyR6XdJ8XhYS7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TYNngI+h;
	arc=none smtp.remote-ip=209.85.222.174
Received: from mail-qk1-f174.google.com (mail-qk1-f174.google.com [209.85.222.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82260606A68C
	for <linux-parisc@vger.kernel.org>; Tue, 22 Dec 2026 21:21:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82260606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TYNngI+h
Received: by mail-qk1-f174.google.com with SMTP id af79cd13be357-952e8420bdbso109576785a.2
        for <linux-parisc@vger.kernel.org>; Tue, 22 Dec 2026 13:21:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797974480; x=1798579280; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jAiN1wsoSl5iEsunvD1hICWAFwkCWgqT3J/Jr+Riq9M=;
        b=TYNngI+hixlNFGpck18IQmXsOIh6W8Ci8Ds5FxV9rzzRfbbKnjjJseWUvKgJKG9C6n
         nvb/SIu3bMiIGQKnyDVuwUlR03MXFO7wNk9qTdmmAeacd7Uk9rNV8OlKCz1QKd7KMYxF
         +OZVttLqK+4lcmAcasJlkvLsN6gGwz/pP+O6yWR26qT0LaP2FuInEn7zL30fDtuEqGSH
         gqPWZsdTOxYISJ1QuY/QEsXPMCAZ16GINe3OkSrqhL1DbnzRVzbMbo3KhEpF44mYmb3G
         6UjA7HZ4Jme1NNc1SfxBzN1zgTGnafUcLVff9mEpkPBQ9oxcWBDOUX64LGRZsF71pICx
         RGFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797974480; x=1798579280;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jAiN1wsoSl5iEsunvD1hICWAFwkCWgqT3J/Jr+Riq9M=;
        b=ut+yfAG9AHxUdLG2sZ+huPHO05RyDsHvVmsH66kHef0+tBzPACBrnEgYc/l+ApPhHm
         Rtw9khz9ynLi9AKVaEp2PkVz/3x+VI2znUdV/Z/BbOEQHBB3+VIaR7YTm2RXp8RBXyXd
         FdD7ulDENb0ylygvx6TxojiKoJnoMB3c2FENI14UTndmC1A/+6JmHBjhBu1HTm9J4b2J
         +iv6rZXjZ1rDWNTeIpjGXD+tbX4HMK9rpAl5DI+0nDy5wKqdFYOCnbQHCVj/7HJpati+
         9T37Sx6VXTZRhmv6cyCVxNxJ7DTU+lrz6gWnLuTelkQpNp4PYHjPPM85CrljNXk6yQUC
         ARtQ==
X-Forwarded-Encrypted: i=1; AL+hErECCHhi8E4i04Vgx1gVxGhSeByRwUmgGIMROwCoXCsoiYBLeEapA2yz1Td9vK8dRJGxjx10yOARYpvSjJM=@vger.kernel.org
X-Gm-Message-State: AB4q+uEE5jgMc0dyjI1BicSJK2oBM3SVV3eS5N9KjFILhYUGo1X2gCKc
	34X4Mhapa8fEBcpW7Lw2PTWjDkL0EbuZMShN9/OodcHdFPSMk7+sVdFM
X-Gm-Gg: AZFdTZfDNMbMBIRVsW1UvI2JZkcDNIAHdlDXTpu2nUKkbQswTopAcAruxzJhwXkLxkV
	rV1uC1LGleIVS/i+8JidEfvvjX/QJnqEpR6vuBLT+D1ixYgTUOySBx2amAjJAnqPl7ZjH8KSkx5
	TKDXAnU05quxfoStgBu28rkEXfemtf6Nh7D6l9gPUuX8VHlRmafhAX1pEFIvk+YopiNoDfTXP2t
	MTCIWrAwtJkqxVPFF/xNVL1GQ+ixofp1pKOYnpCXTlWxVoSSrMCFh8TUjSceqdCVVd113Rt3UPb
	9gHBBw05Tqvm+0qniC+0yOzrm6AU77G/8uOM/YcB9KHDq5yRjxPRhMHnVf5xl8fj3Io79i421NU
	UwJJ7gwSugNEmayLexr86u6wcwY9s8Hmai4lIu+wQHJGuvh1a3ppHTizU6TxE+vFZ08Xaf15h3S
	RPvU0yajK9TBK+uWkXg2GRO4X2GcH6oU5uvpdIO7FHCuVeo6Dhcva/siux+ekBtT7ICpbzW9qXR
	lYhpFuSDOASST/2U5N+qmDTVp92Oubi13jitdvSvo3yEyw45IKcmEIm/TWTlzsYg59P5c6uSJFP
	A3bLZC2VEnb+tI5SU8/ebYGdbCu1qBFfb3HxIPlRqD3SuAhNK1QmtQ==
X-Received: by 2002:a05:620a:3f97:b0:945:fe1c:82b9 with SMTP id af79cd13be357-9562c9bae92mr664076885a.46.1797974480317;
        Tue, 22 Dec 2026 13:21:20 -0800 (PST)
Received: from [127.0.1.1] ([187.15.141.23])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951dfa050d1sm919120785a.27.2026.12.22.13.21.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 13:21:19 -0800 (PST)
From: Nicholas Dudar <main.kalliope@gmail.com>
Date: Tue, 22 Dec 2026 16:21:02 -0500
Subject: [PATCH RESEND bpf-next 1/2] bpf, parisc: Add support for BPF_MOVSX
 in the parisc64 JIT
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
Message-Id: <20261222-parisc_bpf_jit_movsx_20261112-v1-1-6ac19397562b@gmail.com>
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
sign-extending move, dst = (s8,s16,s32)src. The parisc64 JIT does not
look at the offset and emits a plain move, so r0 = (s8)r0 with 0x80
gives 128 instead of -128.

Sign-extend the low 8, 16 or 32 bits of the source with extrd,s for
ALU64, and the low 8 or 16 bits with extrw,s for ALU32. Zero-extend the
ALU32 result unless the verifier inserts the zero extension.

Under QEMU on a 64-bit kernel, with test_progs built as a static 32-bit
binary with jit_insns only:

  # ./test_progs -t jit_insns -d jit_insns/helper_calls -w 0
  [...]
  #201/33  jit_insns/movsx:OK
  [...]
  #202     jit_insns_blinded:OK
  Summary: 1/46 PASSED, 0 SKIPPED, 1/5 FAILED

Without this change jit_insns/movsx fails as well. The five failures
left fail without it too. jit_insns/helper_calls is left out because it
does not complete on the 64-bit kernel with or without this change.

Signed-off-by: Nicholas Dudar <main.kalliope@gmail.com>
---
 arch/parisc/net/bpf_jit_comp64.c | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/arch/parisc/net/bpf_jit_comp64.c b/arch/parisc/net/bpf_jit_comp64.c
index c326fa737ec8..315ae2a3ead8 100644
--- a/arch/parisc/net/bpf_jit_comp64.c
+++ b/arch/parisc/net/bpf_jit_comp64.c
@@ -619,6 +619,17 @@ int bpf_jit_emit_insn(const struct bpf_insn *insn, struct hppa_jit_context *ctx,
 			emit_zext_32(rd, ctx);
 			break;
 		}
+		if (off == 8 || off == 16 || (is64 && off == 32)) {
+			/* Sign-extending mov: dst = (s8,s16,s32)src */
+			if (is64)
+				emit_hppa64_extrd(rs, 63, off, rd, true, ctx);
+			else
+				emit_hppa64_extrw(rs, 31, off, rd, true, ctx);
+
+			if (!is64 && !aux->verifier_zext)
+				emit_hppa64_zext32(rd, rd, ctx);
+			break;
+		}
 		if (!is64 && !aux->verifier_zext)
 			emit_hppa64_zext32(rs, rd, ctx);
 		else

-- 
2.53.0

