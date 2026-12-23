Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797986310;
	b=hidy+TZBg2cmalc5+YFqKoydCsMjwtjzlrfzSLzmcCnWjKpSIK8IuuUnqUhXxZNqVOOM
	 ZqVQaD8VbjOx89p4JW0Rtt72pWcj7pRMoRe2M/fa/oWEFMgjab8dBGq2hhFb0wGYNaXu7
	 77196Kgohq4rm3VD1xP7nyFPrsTNvm4fcyksPl0wwByQNyH2/VKByQ02ckz6JMWKEWGJl
	 joU5ly5e6j/jVBIcik5zfttsAU6c6jlQP7SyztMzL1qkn0mIIVHysMOTDRFJFf+biijjI
	 Ys76Aw5r7ShQfa9w4vWUXBHEoD66O4NYYOMsmT1XxaOSsZFaGj56UUfVkOBMB2ygg4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797986310;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=3qBjSt/lIT5h5AArEWBcZiQry8JBeVkr+arVdZjy1OI=;
	b=rrb05bmiE/9wjudW1dI/1UOM0z1lR5/SJ4Vhkp19RV7i/5L8elRKiiSiGeySb/mCx7P+
	 njzsu0HGjE8oOcD8Z1EIX70pQWubAQYEW8gbHYoXoZoz2WiYaocNw/leyc660rEFpA6OZ
	 jMZXYm6+N4PuhRKRf5oAO07fBVnl+zLkjJn7/F0omboIvLa4b3u54Z+znjErgRmAY/t4T
	 TJkbOoQu89xfxOR/e4ndO8mjWf9E63W8VgiMvLLyyIinLoPn+GAxfRN4tvTii8Q76hS2B
	 1h6zFIggRBUsJ81962QXGxYtVprZQk0YhDfl2yIbtu1wVkHOXxakiXc5RscKrorJH9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=akC8wrLO;
	arc=none smtp.remote-ip=209.85.222.44
Received: from mail-ua1-f44.google.com (mail-ua1-f44.google.com [209.85.222.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84207606A333
	for <linux-parisc@vger.kernel.org>; Wed, 23 Dec 2026 00:38:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84207606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=akC8wrLO
Received: by mail-ua1-f44.google.com with SMTP id a1e0cc1a2514c-99e0082c434so243001241.3
        for <linux-parisc@vger.kernel.org>; Tue, 22 Dec 2026 16:38:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797986309; x=1798591109; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=3qBjSt/lIT5h5AArEWBcZiQry8JBeVkr+arVdZjy1OI=;
        b=akC8wrLOSVpxucYpUd36YRa7jtNzYBz4YAgDbzMhZ1N6OUYlowG52TLIwvv6FS8Aon
         G1+hh/hdzSXtwvyeiHjFOA2sRXkTaW6biH3VH6npF2nBvU+xO78rxaR7mViMi9zan+X3
         cMRJrEnJVnbu8U8/q9JKwOMnD3PSAfF6mdOEZ31XA60BIc0R2Rzhpv5CU1wA62eukK6m
         jDfVduIHli7l4c8DGi5wr3ja/Mi8irQ35b0ygXaD2RAKkuGMFH586C6Nze65e8mVRjkv
         sJpwMBa0jBiuMzv+HiUEsaMuQwmCPUhiZGlRw+sGlZY5jB8yvHtsK9kBs6k+LS5FdH4D
         whSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797986309; x=1798591109;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3qBjSt/lIT5h5AArEWBcZiQry8JBeVkr+arVdZjy1OI=;
        b=xwBihSD22Q88FIt0wXfnSzIGHVe5cr+Z1hW8GPzpX5cfXu1Hz6GTHRCkPWoXiqkAhF
         bEkEiePiGOHfMe9uNuEagDO3J+jFVDRgKnWzRFMmAP6oMsam6tWRQe2JvXU9XDJMRAVQ
         NbzdVWdphGWNI0x6ooDXsvQTMYJF9tmHMACeoImewLVuXssZjF0B6oP24dCs0map9Zoy
         +mYZk3PZ/sVXogoYFvIC7Bm9khO6Tyei+xjGMmldEGqjyupg9X9jWJP9U3d6kS3Mbemz
         Kqvqr0BmJ7FCHXOXjlStd2/C39VW2pUTtx+bohI3Ejo6yg8zNI2Cuf9j+QO1A6zMAIt+
         44Ww==
X-Forwarded-Encrypted: i=1; AL+hErENpfhlA12tyCTEKSI1FdyUjWNAy0a5NvWXrkbBax7RzLGhHhtunjwOhekpcEsxYBjNYFdMeCrANwT5fHU=@vger.kernel.org
X-Gm-Message-State: AB4q+uG55LFTTdO/OS0qaTdibfMVNuELHgz9zQHuz4PQkn/0MiLF4HN2
	zQCFLFaojGGcKdrAJy/d9exhJ5BTDCP8D4ZBNmG9YeHuBomW7j4F2/oH
X-Gm-Gg: AZFdTZdnWxaFDU+AG9YR1NpGugDl5ee9+HKDszzHV7FeT7CoXCZbIY+xwIf89GcLxSK
	JsYdzMgpgpICwkX3ffZWkfrPyLBYdEzFgWI+PJffNpsDnDnujlaSrrzY9UVT0qaJE3ZDOtdEQkg
	MF2x7mnTUC6H5nwi4qADcDDbJPW7Wo58ZEeWgY9uMX96psKWXDhVbOmmwIbPbftQI3lL6vQWsZw
	BdvK3uJX/4kKBDsF1u8cRN2yHM+nog5xa5fxO7aqvQgNYceQIBW5Vbho5E493ogy5C2taZixncw
	/uOAwZ8fW9xlKDlwkbvYElEpuNHLW5V54XMQazvKHI5vSoBJCPfZlEUWvcCBsXpOpm3GFA0RkhR
	piPp3xI6ciThig/Jeiuha7kFjdaaJ9d59QXIuFKXrgVcBtBLNeGYeXwCzjiGgb8KkmA0XQxn1sL
	MIzh/meB2jbjj3K2lIyTHiy2L30y9vIhigydPEE7nyeIqOoSiSWr3D9CVDzx5XVDyuqLlbirYpa
	7mQ3z0uj5x6F9D+7KnsXXRKXjV52WY8ki0Ku74oO7lOY/gh4E74+YtObHEreXMpGbqjOoalcAyU
	g6ioDGqeOi99SfeUXSA3KhYmZ3rx/ylvSKcJtZHN4OqzcfFt/+NPKZilgMZ5rXvm7vjcOrNxiT1
	kDIclOK+j8AudFkLMVb7/UqarICqqKVuh522nDZ63+Mw62tXqTXliYh2hVCyopI1Rqt5qpqCLvA
	==
X-Received: by 2002:a05:6102:3e84:b0:7dd:8006:bade with SMTP id ada2fe7eead31-7ddbffe4f04mr1300763137.7.1797986309305;
        Tue, 22 Dec 2026 16:38:29 -0800 (PST)
Received: from [127.0.0.1] (14.43.72.136.bc.googleusercontent.com. [136.72.43.14])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7dd908f8bd3sm3893399137.9.2026.12.22.16.38.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 16:38:28 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Tue, 22 Dec 2026 16:38:25 -0800
Message-Id: <DNROY9S7E74R.3OTQO0H6W9ZWK@gmail.com>
Cc: "Martin KaFai Lau" <martin.lau@linux.dev>, "Song Liu" <song@kernel.org>,
 "Yonghong Song" <yonghong.song@linux.dev>, "Jiri Olsa" <jolsa@kernel.org>,
 "Emil Tsalapatis" <emil@etsalapatis.com>, "Ihor Solodrai"
 <ihor.solodrai@linux.dev>, <bpf@vger.kernel.org>,
 <linux-parisc@vger.kernel.org>, <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH RESEND bpf-next 0/2] bpf, parisc: Add support for
 BPF_MOVSX in the JITs
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Nicholas Dudar" <main.kalliope@gmail.com>, "Daniel Borkmann"
 <daniel@iogearbox.net>, "Andrii Nakryiko" <andrii@kernel.org>, "Eduard
 Zingerman" <eddyz87@gmail.com>, "Kumar Kartikeya Dwivedi"
 <memxor@gmail.com>, "James E.J. Bottomley"
 <James.Bottomley@HansenPartnership.com>, "Helge Deller" <deller@gmx.de>
In-Reply-To: <20261222-parisc_bpf_jit_movsx_20261112-v1-0-6ac19397562b@gmail.com>
References: <20261222-parisc_bpf_jit_movsx_20261112-v1-0-6ac19397562b@gmail.com>
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-parisc@vger.kernel.org
List-Id: <linux-parisc.vger.kernel.org>
List-Post: <mailto:linux-parisc@vger.kernel.org>
List-Help: <mailto:linux-parisc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-parisc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-parisc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-parisc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Tue, Dec 22, 2026 at 01:21 PM Nicholas Dudar <main.kalliope@gmail.com> wrote:
> Tested under QEMU on a 32-bit and a 64-bit kernel, with test_progs
> built as a static 32-bit binary with jit_insns only. jit_insns/movsx
> fails without and passes with the patch for the respective JIT, and no
> other jit_insns subtest changes. jit_insns/helper_calls is left out on
> the 64-bit kernel, where it does not complete with or without the
> series. Not tested on physical hardware. The commands and output are in
> the patches.

Helge,
could you pls review the series and test it on hardware if you have it?
On 32-bit and 64-bit kernels with CONFIG_BPF_JIT=y:

  ./test_progs -t jit_insns/movsx

With your ack I can take it via bpf-next.

> base-commit: 0021f17128de5dc0b19f1a523f448df2440d8088

That's bpf-next from Nov 12.
Pls rerun the test on the current bpf-next.
