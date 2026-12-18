Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797629391;
	b=xWOWfsrQsZEqomcL6DOeB0eOA87cOnGZ92GnfsUG/V2LIqVUanGrt66KEocrQ2gj/9fo
	 EmEJ6WpUSHdyjSlFtEwxDzIwXTO6b7emGAkl/Ek3xOAFoOz7R1E0EfQxzvaNfgz+openr
	 6tUqyQG3vcJ8dMBhL9VB2Afh3jhU9jhRLKoLQVQwG0YbJUP1wDyXJ/vGu+JooFEM7V4oF
	 p0X8rPPRT61pgvAJDLEvXWT+UNF59Cp5C9or6QJPoQnK2rsf+4eHi6iyasf1NzD95U98g
	 MNrZmBTKpPqIMj/hsr+fZwWH3JbjqjGjXHokMo2/mRnm7djN2Kc4h73Q83F0vSHOc6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797629391;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=kBnBFYR6R4WJeJBjRueKnLLGHnN7uMXt8Si6Rgx1Uhg=;
	b=OfR50YcRgwoBu5TtcRSsv6IAzsGS+ywhZJeVTyZTTq0KZTtdmV2GU4cnGGdYYRShSLz0
	 hkYywSSnwCGyLI5q10oieXWcIQYnyumPh4v7QSah5w7YWd59BvWdgzkdqJ6L0X+O67WHF
	 Ukcnh+SndKUoyWFjVze5MLSbOWtOyvG+6Vr6rOhwpB5WQ6mEFoNtJ3snCJu1x16U5U4vO
	 QQOEWBxq8zSCijuJesMti9QpB8sE/kFRxRfg5C5rotKFwGjYO5TZGC6m06IBy8rlCDlzx
	 bC0O49hwwhGDn0LfXoa6GC6q4GeO4IQWXxLLzQavCI+WYF6R4A3NeFWkJxYPRnBHMxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=galois.com;
	spf=pass smtp.mailfrom=galois.com;
	dkim=pass header.d=galois.com header.i=@galois.com header.a=rsa-sha256 header.s=google header.b=boirnOxz;
	arc=none smtp.remote-ip=209.85.210.181
Received: from mail-pf1-f181.google.com (mail-pf1-f181.google.com [209.85.210.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E4F5606A32D
	for <linux-parisc@vger.kernel.org>; Fri, 18 Dec 2026 21:29:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E4F5606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=galois.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=galois.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=galois.com header.i=@galois.com header.a=rsa-sha256 header.s=google header.b=boirnOxz
Received: by mail-pf1-f181.google.com with SMTP id d2e1a72fcca58-8dfd7870927so1340559b3a.1
        for <linux-parisc@vger.kernel.org>; Fri, 18 Dec 2026 13:29:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=galois.com; s=google; t=1797629390; x=1798234190; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kBnBFYR6R4WJeJBjRueKnLLGHnN7uMXt8Si6Rgx1Uhg=;
        b=boirnOxzKUA1LjRYrVGKwHAl/cRSRl6XG/wi5wAfxxmLPTQLVe/XqyrNYv4a/+Tg3q
         BNjs07ljgxDjUQNm83Fs6ZxOUysZ2UOkLS9yPYlb5l21K+PU9rCP/dThAPieViLESEyT
         mEpcKj/fXsbBXVOL8qItiHw3jJaqOEM+YPVdwLb6FYY3FAoKfsHqSpDJUs0nGrRLaN9a
         HHZ3YltVrvDdh3d0s1hKgOmXxd2qA2BspqgGNRzfsB/AoS97U+90QMFsKI7ZYmXgzqDd
         FwgkRTuVxiWZ0fwEAZvBXY/WAzC21Vihlaa1sqy6UHhi+ZvhfQny22gL4oZ3SkhMfrCQ
         vuHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797629390; x=1798234190;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kBnBFYR6R4WJeJBjRueKnLLGHnN7uMXt8Si6Rgx1Uhg=;
        b=X3zz2TWItmjCMqfFP5mvQOMmBjXcpkVp3ybD05Wsw1lxNyufbLWQLWxYb52ELxZV5b
         cCzAMAI77NXK5joFubKRP4RlFijIKQDgLmZxZXJCITPWMoT2cGFh9u6DeAHhy2QZugBJ
         /yRtvLPl5bPXTzu+jtEz+DKprRmtHvjlfqopbb8udqgwaukhhX3irb+RBaEJxQuh2RJ7
         HsHUH8MwBCjQMXdLqh4w+ZKjaqFeGis07mho2kB/hTAqDMnseNth7Kg4laDznu0kGphc
         W0u7t+C7fEwJxx1cPmVGZRKmStHw7yBVP9HQKFaH6N6bPGpBQqz69qhVHqc56TyfihtG
         h4NA==
X-Forwarded-Encrypted: i=1; AL+hErEBbkIe7Xy3WKntddc10sKR36WF6Makp6nEUtt9nYQoDb/h8j2NB3tUrFbXIP1LtZ4hD9pl4buZcQ1icO4=@vger.kernel.org
X-Gm-Message-State: AB4q+uFs+CMhf7BrTgZDPOSqWCc/bv7yUdH+uc+fQNRdGDZmBdFUnj4z
	J/v8NMyt5p6viq52OySN10K63n8dGp+2SaKzF81KuODnLY5oL6PY0UMkt9V2KFnuCZA=
X-Gm-Gg: AZFdTZfPynIaQz/fL2QM5AaRsC+m6clP7ETmRHUeRwPXflybZ6kEhZM+c6gcnN0cFor
	GBCswHJj3Wzp8HXEZ6aLbyv737w3KQSdNJ/NL+Kiowz9L0AuuoCvFv8Qu4OjWSXWsz51znJv4Lt
	FBiBLgTmXCmLCpSRDlIlr7imKDYKhFJEscvcwnxrgUV/2JqsnGSqA/yg++z453zg7VRipLzScJM
	ENSKfAoNsJs3Ur9F+1b1ajpZ4hlV3DSau0ka1VexYnVAO51kK/zoo+k1UUgxQHXrMTgKURHLnAP
	CZKjbrHP4mw9Np+xqebRm1tDf6VK2suGHKk3Q/COpGPNO6Jyrdx6uLSHTxpBQEnrk/dUdslIbFq
	gR7rzmuPod5oqEyErixxUqTcjZU7Erugnb303OgUpD4pSvSEI4WpyaHZu2hV9op96Y2+xbf/TIv
	YekKl5IwXY+1utyIfipYgmNndLG255sA2cmMNFw2m1a8UKmE6ouXTHZRxpKSgTUihdlnVPuDMCC
	CkChBFf+ySGwC0EUrWqPr54M5/qqDg9O1DbYduebqOQcAdV2h7FcTezMLuwipgrBIstELRAL1qP
	spQtZ/TGHOYKnCjB3PVUuM8RGx7z92PwRECiOZYXxxi8IV7Aci/yZBjwag03BssvbSjuKLmMi+c
	7dJWEpgMf3PnkPzJa6WjU3sXXAhdPyIoHqquDsnYLgl6izT5Wnyf7S+x+dWfY4xO+ybYrX3s4qC
	jdvoh3S7XZdtnAruNETvRSgaI13LlFTZL7mjB18GS/XL4VhT2Cz4q/48iE7LarsYhq5jorjnF3q
	o72V2YZUDJvfpYq/dhu7mlblyWn0JHww7J3zhOdmThyh+jKL5kOd5Nf359ZmX+hlig05g==
X-Received: by 2002:a05:6a00:4c8c:b0:8e0:6731:e683 with SMTP id d2e1a72fcca58-8f22c5d4e7emr3257063b3a.45.1797629389734;
        Fri, 18 Dec 2026 13:29:49 -0800 (PST)
Received: from langston-ubuntu.galois.com ([2607:f0db:500:3::2])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7a6a27acsm12003772b3a.54.2026.12.18.13.29.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 13:29:49 -0800 (PST)
From: langston@galois.com
To: Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>
Cc: Langston Barrett <langston@galois.com>,
	bpf@vger.kernel.org,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	John Fastabend <john.fastabend@gmail.com>,
	Maciej Fijalkowski <maciej.fijalkowski@intel.com>,
	"James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
	Helge Deller <deller@gmx.de>,
	linux-parisc@vger.kernel.org,
	Langston Barrett <langston.barrett@gmail.com>
Subject: [PATCH bpf-next v7 2/2] bpf, parisc: Size the JIT frame from the program's stack depth
Date: Fri, 18 Dec 2026 21:29:25 +0000
Message-ID: <20261218212936.2353958-3-langston@galois.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261218212936.2353958-1-langston@galois.com>
References: <20261218212936.2353958-1-langston@galois.com>
X-Mailing-List: linux-parisc@vger.kernel.org
List-Id: <linux-parisc.vger.kernel.org>
List-Post: <mailto:linux-parisc@vger.kernel.org>
List-Help: <mailto:linux-parisc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-parisc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-parisc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-parisc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

From: Langston Barrett <langston@galois.com>

The parisc JITs give a program that makes a tail call a BPF stack of
exactly MAX_BPF_STACK, ignoring aux->stack_depth. The prologue means
to do this for tail calls, but it tests REG_ALL_SEEN, which the 64-bit
JIT also sets for any BPF_CALL, e.g. to a helper, so any program with a
call gets the same stack. But a program can need more: may_goto adds 8
bytes and an inlined bpf_loop() 24 to the verifier's stack depth, and a
tail call target runs in its caller's frame, for which the core now
reserves MAX_BPF_STACK + 32.

In the 64-bit JIT the BPF stack begins at the bottom of the frame, so
those bytes are written below it, into the frame marker of the JIT's
caller. The 32-bit JIT rounds its frame up to a multiple of 64 bytes,
which leaves 56 unused bytes below the BPF stack, so it doesn't write
outside its frame, but only by luck of the rounding.

Use aux->stack_depth for all programs. This depends on the previous
commit ("bpf: Size the tail call frame when selecting the runtime"):
without it, a tail caller's stack_depth is only its own depth, and its
frame would shrink.

Fix written by Claude Opus 5.5.

Fixes: c95e269773b3 ("parisc: Add 64-bit eBPF JIT compiler")
Signed-off-by: Langston Barrett <langston.barrett@gmail.com>
---
 arch/parisc/net/bpf_jit.h        | 1 -
 arch/parisc/net/bpf_jit_comp32.c | 9 +++------
 arch/parisc/net/bpf_jit_comp64.c | 9 +++------
 3 files changed, 6 insertions(+), 13 deletions(-)

diff --git a/arch/parisc/net/bpf_jit.h b/arch/parisc/net/bpf_jit.h
index 074115c93c..8d1f8116b5 100644
--- a/arch/parisc/net/bpf_jit.h
+++ b/arch/parisc/net/bpf_jit.h
@@ -78,7 +78,6 @@ struct hppa_jit_context {
 #define REG_SET_SEEN_ALL(ctx)	{ if (ctx->reg_seen_collect) ctx->reg_seen = -1; }
 #define REG_FORCE_SEEN(ctx, nr)	{ ctx->reg_seen |= BIT(nr); }
 #define REG_WAS_SEEN(ctx, nr)	(ctx->reg_seen & BIT(nr))
-#define REG_ALL_SEEN(ctx)	(ctx->reg_seen == -1)
 
 #define HPPA_INSN_SIZE		4	/* bytes per HPPA asm instruction */
 #define REG_SIZE		REG_SZ	/* bytes per native "long" word */
diff --git a/arch/parisc/net/bpf_jit_comp32.c b/arch/parisc/net/bpf_jit_comp32.c
index eea0a34a3b..6ca630886d 100644
--- a/arch/parisc/net/bpf_jit_comp32.c
+++ b/arch/parisc/net/bpf_jit_comp32.c
@@ -1483,13 +1483,10 @@ void bpf_jit_build_prologue(struct hppa_jit_context *ctx)
 	int bpf_stack_adjust;
 
 	/*
-	 * stack on hppa grows up, so if tail calls are used we need to
-	 * allocate the maximum stack size
+	 * A tail call target runs in this frame. The core sizes stack_depth
+	 * to fit it when the program makes tail calls.
 	 */
-	if (REG_ALL_SEEN(ctx))
-		bpf_stack_adjust = MAX_BPF_STACK;
-	else
-		bpf_stack_adjust = ctx->prog->aux->stack_depth;
+	bpf_stack_adjust = ctx->prog->aux->stack_depth;
 	bpf_stack_adjust = round_up(bpf_stack_adjust, STACK_ALIGN);
 
 	/* make space for callee-saved registers. */
diff --git a/arch/parisc/net/bpf_jit_comp64.c b/arch/parisc/net/bpf_jit_comp64.c
index c326fa737e..aab051df93 100644
--- a/arch/parisc/net/bpf_jit_comp64.c
+++ b/arch/parisc/net/bpf_jit_comp64.c
@@ -1121,13 +1121,10 @@ void bpf_jit_build_prologue(struct hppa_jit_context *ctx)
 	s8 reg;
 
 	/*
-	 * stack on hppa grows up, so if tail calls are used we need to
-	 * allocate the maximum stack size
+	 * A tail call target runs in this frame. The core sizes stack_depth
+	 * to fit it when the program makes tail calls.
 	 */
-	if (REG_ALL_SEEN(ctx))
-		bpf_stack_adjust = MAX_BPF_STACK;
-	else
-		bpf_stack_adjust = ctx->prog->aux->stack_depth;
+	bpf_stack_adjust = ctx->prog->aux->stack_depth;
 	bpf_stack_adjust = round_up(bpf_stack_adjust, STACK_ALIGN);
 
 	stack_adjust = FRAME_SIZE + bpf_stack_adjust;
-- 
2.43.0

