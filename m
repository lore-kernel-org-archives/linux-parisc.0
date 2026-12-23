Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797997222;
	b=0BfYO/rNEwr5zboz+gNygzcEcPOsKFWMHYgb96ypMXHQhYjkgZCA8fLlFUmUuzHJGdKE
	 kJtLeAhoEWnqI6psU30+jlq2NQ9TNE1hndp4xykg9Kfq98oMPrQClAo6zpMT41jyDLKVy
	 EgEUWzdEVRaVu6n4dQ0QB4IlJT3CapBgXsv2vmz3bBjS5HnOpgygIOQGVNgJ7rSs9fw9j
	 rL5RcYQvV9zqnKGQVScfLWMxENaV+xtGaSXE1o3+QqKOoarg3UA1uvnT7ORSq4/NSfgP/
	 SB5l+KoaT8jsaV5jQ2LPq6qR/13l8XhzOiBUN0t++S0BQS9WIX9V/pl7gKN6gVwTHcQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797997222;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=6En277uV5XdrUQFH4gyvJV10ntPztXrnTz27HY/tCyc=;
	b=rNa3UhnZm8xN5Q1K7gGkFm+ZZzvo92CN/vCA6CFTDbQtvS6CbZuMt+FZGvXw87doNdAf
	 rGqyKetkDj67RxG0jW6NsVDrr2BoYouIItcVOq4dXAXKrFR91nFYUoIMdZBmHd3sf7WSQ
	 4cw3XM4Q+9YJqxqDQ004aTkGNmA7yexatMvG9Ub4Q/dJ5hGaHTbooHj16Nvwqg4ZJTiAd
	 Rzfr+h55+5gQTn8UagECxiVXjOY49gEDymZYFXnQEsWYLKF40yE/WqEjcb0+axkweDsmY
	 bj4usofMRdaXnFZWYas9L+bwRGGx6CevKdCrfBrCEMxpdbJ2/9y2h0BO6K2VLIZDcdA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FrDdTZq8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.43
Received: from mail-ej1-f43.google.com (mail-ej1-f43.google.com [209.85.218.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28775606A334
	for <linux-parisc@vger.kernel.org>; Wed, 23 Dec 2026 03:40:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 28775606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FrDdTZq8
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-c521de65d01so215738266b.1
        for <linux-parisc@vger.kernel.org>; Tue, 22 Dec 2026 19:40:21 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797997220; cv=none;
        d=google.com; s=arc-20260327;
        b=VpdfyP/tvoys8jsvYOtptdbTUCiowfD2QrRcxc4TY5zm5YxiBEqTu2Rjem3firnN6A
         ULHI41IrLVRFiLQxEZIxRnRwMXATFB3cERROP9TmkihlTMC+GoMVEYyXUE7oCh8SJRNJ
         XtIDfL32hExCDoKAMhoRD8ojS9qig1numkiXtWqj11ekFPegO6uJcWnLxh2+HGeP9fKp
         gl75/0DLnVszgnVjIruj8stlQquxkmiqjyPYybfzXU4AHiWGESJmBZf+8hIA4lElgeBy
         +OTArGM7HZsXvBJV575eT2O+XKSoGvlEnyq0qy4TPGYOf3WDuHLVFhq/lm5n+VYeoI+z
         6s+Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=6En277uV5XdrUQFH4gyvJV10ntPztXrnTz27HY/tCyc=;
        fh=WYKKhNZKm/OVE6j7HpQn8ANlbxsiJxAg0djrxnMPFzs=;
        b=rziqzd/cmBficHpyWZ4hVL2ZNVEl/O7TOUnPlDHB/izc7URIuetYgaE1PmYJUxuImr
         FT+Uixbc6cBdUtQbz7WKMnLld1xONFuGeszG1a6Y9k+NQzrRKyp6K6bDfX8ADFmWo4jA
         HqD7QwShPy2wglYhRzDbjc7hiT4bFQrOkVZTLWzayD6RjVzlwxhi664BHzMkA3/SgKOr
         jCPN+QFlE1oJ9e5gNUA9rGHPGLWnCs5XDxg+uziKf9IQBXE98SQ7WwXFlpHf8Nm9/goc
         LB4BFFsRnp2lkU5A+aGbyM9OY0RLlOc6CI0VJEnWfcw8itjvh1yhuZQUG8UPn9djI7UZ
         RXVA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797997220; x=1798602020; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6En277uV5XdrUQFH4gyvJV10ntPztXrnTz27HY/tCyc=;
        b=FrDdTZq8DPmmmGd7KcEXnFxvX9zvdHFdn8CfzQCrX9RDFwK+d2LG+Xkq1c6c97FzrR
         X9nMUMF9u1JSqEZdDaLu4DsTNeegljolIxttPjMIBFlZxs4ZMPVbVhddw+xJ9xXVkq2h
         SSeHYRNN29HGPawt/q7Gg3Jb9WIK/DviDWGeuYm4hZ+JKGF5c8zA/ZqSY77SKvyDf9wf
         oaJjsFdWSCQcIrPs7k8aywLM8NVj4HWhp5F7odWNVeZ14p0gDbQrWnhhrm3706kr6RCm
         JkzdbBUaShuijC02JZbcc6jxeUF/fYPziDX5EgxoxB1zGci75Rsim+atx8ei+L+lQnQ/
         HwQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797997220; x=1798602020;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=6En277uV5XdrUQFH4gyvJV10ntPztXrnTz27HY/tCyc=;
        b=UVnme+InOjKjEjw7J+kv7A8Mg0UGKHsPUaVrcdcVYKFH11t/HlE1Fbpgm9Xq4amah6
         sD9E8uKAv17SCbL69Ih+VguU4ryl2uPVcZ32UKbnosTgv9FbAlFAauzVTZGCigK33uwz
         +nzJb9sK5x3uWplcIHYOfATNEaWdjAQYStzizMR4dusXhWHx2YostHByoqpjj3McN7qi
         B95aVNRTUw2ySj3iYgZoDwaaKSP6CpMseYxRfEO4l3AlO+oHWpJnAAz2K5L5C4aZZy64
         RnV3sFH1G5cA+jzGJBZfF4lgbk6pemDZOHpfQXmrtDegaO6etrmI1CZ1zOhcednrVtbk
         JZdQ==
X-Forwarded-Encrypted: i=1; AL+hErGB0m/KTd6ySl3G13rHy2gIFS8rzoOVWOkz+NgOglZs+XQmVS8nW93nL4cEODgmOs6AFkIJo6TugKc6MKc=@vger.kernel.org
X-Gm-Message-State: AB4q+uEu1hvCcmzYH/Is+vRnh0+Vkhm4+0X+qeSnjzhMwQQvmWWtFZv5
	n1Y7f3HwOoOw4r0VlIOtmn+MEjvCSGSgpQO6SDQawjP0RUna4p0d+Ql2en3SUimGryT08C5RlPx
	lhlFLmXxJa0+cl8J2eL291xgR64UMuQY=
X-Gm-Gg: AZFdTZe0VL+FW8TITLCJMig6cTy87PD7LJjg4a5cBUWIKJZZWVvpNCfb+MDGKsoPr7t
	O/p9jiPOuX0XpSXdq9NwQ22Q1zMyzR4dq47ieyhkWC4PPklOZLx10He85qRdRxuPbDfVL8X4+2i
	oPYkgeVXj9YhplMD8ZS3HtWC9zPTAKQ3VgGUMKkNWEAQAEffC04xotjvIKysvaDdQVQSKIjF1pQ
	bbwvvOgV+iYzDPmL0U0vyBBg9VUaacbiy9+zAl6OxCQblb/JvT3nsOcQrdoiXWyAbgM0KJ6SY2e
	2b5+dx+3Gk4MvIGIaLyakCRcja0DTg1GrNP1H9enUiDfQy1SNAos8376mKBJ7/G3dL8ediLW+Ja
	45IjYP3tnznM/VhXarjN5y2mdyrcT6sifWUl7OLtZJsEH9pW50CQTGGpNUg==
X-Received: by 2002:a17:907:9605:b0:c56:6835:d7ec with SMTP id
 a640c23a62f3a-c59ea4d2e75mr261569166b.0.1797997220403; Tue, 22 Dec 2026
 19:40:20 -0800 (PST)
X-Mailing-List: linux-parisc@vger.kernel.org
List-Id: <linux-parisc.vger.kernel.org>
List-Post: <mailto:linux-parisc@vger.kernel.org>
List-Help: <mailto:linux-parisc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-parisc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-parisc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-parisc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261222-parisc_bpf_jit_movsx_20261112-v1-0-6ac19397562b@gmail.com>
 <DNROY9S7E74R.3OTQO0H6W9ZWK@gmail.com>
In-Reply-To: <DNROY9S7E74R.3OTQO0H6W9ZWK@gmail.com>
From: Nicholas Dudar <main.kalliope@gmail.com>
Date: Tue, 22 Dec 2026 22:40:07 -0500
X-Gm-Features: Aa3M54pTn1KbOMauEvk7mrQkEgdYvwR-Mc-IiFNdlnjtKhNnXKJjvnJFEaO7NX0
Message-ID: <CAJZwKkhAnb-bThtTRV1HjEmS+rmVi3X4tOmtgBCmynJfY_BNMw@mail.gmail.com>
Subject: Re: [PATCH RESEND bpf-next 0/2] bpf, parisc: Add support for
 BPF_MOVSX in the JITs
To: Alexei Starovoitov <alexei.starovoitov@gmail.com>
Cc: Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>, 
	Eduard Zingerman <eddyz87@gmail.com>, Kumar Kartikeya Dwivedi <memxor@gmail.com>, 
	"James E.J. Bottomley" <James.Bottomley@hansenpartnership.com>, Helge Deller <deller@gmx.de>, 
	Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, 
	Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
	Emil Tsalapatis <emil@etsalapatis.com>, Ihor Solodrai <ihor.solodrai@linux.dev>, bpf@vger.kernel.org, 
	linux-parisc@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Tue, Dec 22, 2026 at 04:38 PM Alexei Starovoitov wrote:
> That's bpf-next from Nov 12.
> Pls rerun the test on the current bpf-next.

Done on bpf-next 204d9a62039b. Both patches apply there unchanged.
Under QEMU, as before:

32-bit, ./test_progs -t jit_insns

  without: #204/33  jit_insns/movsx:FAIL
           Summary: 0/39 PASSED, 0 SKIPPED, 2/13 FAILED
  with:    #204/33  jit_insns/movsx:OK
           Summary: 0/40 PASSED, 0 SKIPPED, 2/12 FAILED

64-bit, ./test_progs -t jit_insns -d jit_insns/helper_calls

  without: #204/33  jit_insns/movsx:FAIL
           Summary: 1/45 PASSED, 0 SKIPPED, 1/6 FAILED
  with:    #204/33  jit_insns/movsx:OK
           Summary: 1/46 PASSED, 0 SKIPPED, 1/5 FAILED

movsx is the only subtest whose result changes, on both kernels.

Regards,
Nicholas
