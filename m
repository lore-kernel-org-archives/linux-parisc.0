Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797974480;
	b=tbcEpRW7h7Pv8hQZW72JLulskPgSpT94qTs6Tb7tEao3+HtLobqLkSoIndEPSoPOTVtl
	 YG46vLPgYOHCWXMXtMKzwQO6u2BjL3qkAPhBGvaBky8a/J6KCZHB3vplK+3l9ddphxMSE
	 Iy43UrLmXeO0zOB20JFPVF/vsxMkgy14O3fNL4ILFrZPPDaKwoic7LZI2SPstf5CKzklO
	 495hGUiQ/WPBeSPNj+LOHu2Gj8aJFEMdmowJO7+PmXMWxw37KUXkEwalZRFAE+DdM3uTa
	 1/7BYtt01SkGwM4F6M2ZRfJIlp2BGsPfFK+N9MrsdNeL0m4VdW60upynmx0FG3UNFGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797974480;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:To:Cc:X-Mailer;
	bh=FhWFPAhlx3PkfOPSMdfzvg8lxyB1LM9Yi9ZslgJUh9M=;
	b=h700h3ekP5hTLpHHTE/p9GCaZc6WYPOUny+x7NuRrbFlsaCWj1xHR0wgi6UtIetnCWHE
	 z2cXm8LNEpiZ4Ap/1oA14zQx3z9Mo3cv9UO/APKHgj8/p93wdi+eIz07ZAG41tzivInsm
	 vWRhx1sjwJ/LU0WFxtdkUyTLJ8XYIaracyi2u/L+NfF1A5FAWxSMjT8zaQAlipkgd19x/
	 zWW7SwJa1R0yct+TQ4EM+kt+tnfHfdvSsnYg35reumSnILsoE77eLt3Z3mZUIciewLKKc
	 ng8pJbJd+XNMFluInKOQaedOp0m8PZIn2Dgb0atq+cHdHSwF2acLQID73WSg49Td3Fw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="HK/nDupe";
	arc=none smtp.remote-ip=209.85.222.176
Received: from mail-qk1-f176.google.com (mail-qk1-f176.google.com [209.85.222.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A02D7606A334
	for <linux-parisc@vger.kernel.org>; Tue, 22 Dec 2026 21:21:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A02D7606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HK/nDupe
Received: by mail-qk1-f176.google.com with SMTP id af79cd13be357-94c71ef500aso95277785a.2
        for <linux-parisc@vger.kernel.org>; Tue, 22 Dec 2026 13:21:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797974479; x=1798579279; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=FhWFPAhlx3PkfOPSMdfzvg8lxyB1LM9Yi9ZslgJUh9M=;
        b=HK/nDupeRwdOyhlRZCbZcDXXzqNVi3FnbCV4R7Q+1AFIUn+aT3+YKGUyj52XDdBklT
         AnERu/BECMYLpIziqpv9CatJANsIhaOKWqtQ/sT/xsnM9ZlHoqtANt5zgfgiBv9vA6cL
         VLPoD4Z7GaJ0bTOtKCezHAHA1qh0KoUpLBGyzgHHjelkfEZG5aE016Zomz1Z5j/SKaMf
         VxlcCbWYL1cbSTF6WKPC1QKRkNjRCEmgtvjMVbNYhBhy0pbJhS+cRXzGVZdWJLCYqpvN
         2VuQPU5UWUXX+8L+Qf4uKMvKnvtOBNJzxxTZnFcp4BJvalttvw142qwA9QVW3pt6irek
         ic5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797974479; x=1798579279;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=FhWFPAhlx3PkfOPSMdfzvg8lxyB1LM9Yi9ZslgJUh9M=;
        b=el9mIplWxZQUQLBvq4ptMeG3b71Osq9YjiMZMJzhuu0OA/YUMA0f1ccW4HSAV/fZzJ
         dJjXQLIpYgDWn91rYklVkmgJ6/9muvYClzmQoi3Kntyu1JSsEIvw9k+RYWN3lQWRJ8yh
         Fl1cuQPtReuNp2+HuqycG6PtAg1IG8mC/BwGQS7vZxfDM+/GsGgmZHg/pBT3t6F+an0X
         /1UGW95thUb50/owYP1hipnsFH+m+vDLkt7jXCskG0oMa+nC7UK+CgRtdPTmCp0XxGrX
         71Awbd3zeoTg79Y4j3GiiIEyQOag7NWc5iZrfmSFSw5uuLMXKndm8cHNqk0WjxUTbLya
         3Lrw==
X-Forwarded-Encrypted: i=1; AL+hErEs8Tfn+zBNLz1bf/lMAv07eqnszWcJ9xJkqKyd65nc3tMZ6ESmEQMBJuPOv7bPZNRmlzNWtLXzSKsjFcA=@vger.kernel.org
X-Gm-Message-State: AB4q+uFMhsPswg1Ubg2dWd3LqrdPO+smT/pci8vugM5ywqe4ovijdmhS
	huL2HGoE52rue1k0Q/RpMG+hhFgiAMhGfXDqyu5EEHF0Ir7g7GXGIIUpzDFs/Q==
X-Gm-Gg: AZFdTZe+GHEJ8Da0l6XNM/+EfFceM0xQYPrTm4tl4UAIvSv0400qdAYQJS36gBCWkqZ
	zsKJmwxlD5uPQX2sOt/qKa7i5hU3tccppS/b7nyxQetUFPo0tLxweugc5LzilDgZWtziVEczOBG
	JzWbbUTfavTX7dtRutLvGuB5bvCmngo5xkAtbDUuyqy3vuAU1A3oeiPmS+yLLOa6JN4wcVbk2WJ
	CgLxXqtLfXTyG1g1EMvzMIM2sq7tk9WuUti9gnimBQbfmrKGWSCAnGyAOl7a3dYewjF/hPcCSke
	+5hUY7Q11y6mSmYxMevxV9uQmR3jmApBKbm1Phwz7ZJe+621P9UKJwdpCF3Ag1hLmNBNdH3pXoX
	alTHmxdFtNdCn1NAAzfpiHJAUUI4OJOV1lf9M5VwxtBID0CjGdb7/GH9ceoPCbt3A2I3F6N8KKD
	ATBTy5ZMBKwAURdx5A5znhA2YbQSVuTPEOQzljo9K850ZRMPfL3lO/MiflmKAb+ZgdVcUNmA2Uk
	fBaopbrRWnu48oevzVIxvYtG0y/dAUpZX7k2F6zvIyqIJ4DJ7CVh7Rl6WkHVdXi+bX5Zq2e/Zux
	3HoRKafuyoiAmGBG0V/pDpiHvS7kTPvfCgP17Z6fFgzixitOELdJvA==
X-Received: by 2002:a05:620a:198a:b0:94e:4830:40c1 with SMTP id af79cd13be357-9562e5cf656mr618359085a.68.1797974478477;
        Tue, 22 Dec 2026 13:21:18 -0800 (PST)
Received: from [127.0.1.1] ([187.15.141.23])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951dfa050d1sm919120785a.27.2026.12.22.13.21.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 13:21:18 -0800 (PST)
From: Nicholas Dudar <main.kalliope@gmail.com>
Subject: [PATCH RESEND bpf-next 0/2] bpf, parisc: Add support for BPF_MOVSX
 in the JITs
Date: Tue, 22 Dec 2026 16:21:01 -0500
Message-Id: <20261222-parisc_bpf_jit_movsx_20261112-v1-0-6ac19397562b@gmail.com>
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

Both PA-RISC JITs compile BPF_MOV | BPF_X without looking at the
offset, so a sign-extending move (offset 8, 16 or 32) is emitted as a
plain move. This series adds the sign extension to the 64-bit and the
32-bit JIT, one patch each. It follows the signed DIV/MOD series [1];
the parisc32 gap was pointed out by Sashiko in review of that series
[2].

Tested under QEMU on a 32-bit and a 64-bit kernel, with test_progs
built as a static 32-bit binary with jit_insns only. jit_insns/movsx
fails without and passes with the patch for the respective JIT, and no
other jit_insns subtest changes. jit_insns/helper_calls is left out on
the 64-bit kernel, where it does not complete with or without the
series. Not tested on physical hardware. The commands and output are in
the patches.

Claude Mythos 5.2 assisted with this patch series.

[1] https://lore.kernel.org/bpf/20260915022905.1535566-1-main.kalliope@gmail.com/
[2] https://lore.kernel.org/r/20260717192714.25C241F000E9@smtp.kernel.org

---
Nicholas Dudar (2):
      bpf, parisc: Add support for BPF_MOVSX in the parisc64 JIT
      bpf, parisc: Add support for BPF_MOVSX in the parisc32 JIT

 arch/parisc/net/bpf_jit_comp32.c | 41 +++++++++++++++++++++++++++++++++++++++-
 arch/parisc/net/bpf_jit_comp64.c | 11 +++++++++++
 2 files changed, 51 insertions(+), 1 deletion(-)
---
base-commit: 0021f17128de5dc0b19f1a523f448df2440d8088
change-id: 20261113-parisc_bpf_jit_movsx_20261112-b9d59d0871d1

Best regards,
-- 
Nicholas Dudar <main.kalliope@gmail.com>

