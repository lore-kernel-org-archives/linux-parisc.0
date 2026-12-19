Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797696883;
	b=yv5TxD2eumo6GURqicyvhaPMfTdJRVdNOd6ZzRP/F2m2UDZcMAHW05kDi86U0OY0R0+F
	 I7qAnwlxrn7g/1XBVpvL9RXQnqlJPPolE7RdOmYzvIR5i83MAkXCGxco+4W09Qft1YFTL
	 LXSzHZPlwqRoWdCK0pcboQGVpMV44wbO7wbYk58VTNGJOadhHhD96sZD+bokdq5zFIVxY
	 Q5gSINRvmT8oA76lCUoYUySSfAM2ToaM+AfE3BFoIqujOtyAd/RkU7uT1UYDnaDo5axee
	 oMwDzed3W03MluDxrxE5A7G80qgmV5x/wwVa4Htd4n7TtYzT1EbIilc5JUf2W8RaVkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797696883;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 Subject:From:To:Cc:X-Mailer:References:In-Reply-To;
	bh=Y51Su9cxdhwl1vfLtsPFrRjraE4qMNXYnTNK/+zCSpI=;
	b=ITX04LMoO3e3adX4RuSGW0jJI69crFUs9F5m+uQVXOIj3lIk5+Ktjz28GHD4MYyiR8QO
	 Di6lEfOTBVIYFYytBKQg8KAgKI2m8q8YvehvJb7dJ2QVp3lqNYGka0V+KZeyFEV+N8Zn+
	 /ZwE572zGaruEu8Q1jTdbukiI77+M272oAWn4oOVH9+P1fHXXWMv1ckNUTBkyC62YAej0
	 tyhvThoOOZb22HnU0gyqZaAUr+wnl/t2FAbo7Wp0KnpjQ0C5MdtNVvCVl03Xrl39RZwdl
	 D5k6H9M1lHJ9JKsGET950rB2yRwXTjOPBtFTDzR+aA525fUSB6fbhiN5uLAKxeOB0Aw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s+mQhLJH;
	arc=none smtp.remote-ip=209.85.221.173
Received: from mail-vk1-f173.google.com (mail-vk1-f173.google.com [209.85.221.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F5B0606A332
	for <linux-parisc@vger.kernel.org>; Sat, 19 Dec 2026 16:14:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F5B0606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s+mQhLJH
Received: by mail-vk1-f173.google.com with SMTP id 71dfb90a1353d-5f1ccf9eb00so444457e0c.2
        for <linux-parisc@vger.kernel.org>; Sat, 19 Dec 2026 08:14:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797696882; x=1798301682; darn=vger.kernel.org;
        h=in-reply-to:references:cc:to:from:subject:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Y51Su9cxdhwl1vfLtsPFrRjraE4qMNXYnTNK/+zCSpI=;
        b=s+mQhLJHYY+arnz1KOv8gsAFm+yIbrGigcn9koyk6VqrSQ+DB0rZdHhchpbV80U/g5
         f30jH4SD1wpL8xPkXEidx4G1H6MlDMu5ZilZq3wnxmIjayyL6f5IkgWvf/z2hfFbfmo+
         PZTQfuOA8Uzq5I7SbqH1T7vnEZkjJH/i25l1smYoqQ4RcifjedL9smYXdz0aM8tbFtXz
         CvAXjSrhuke1NrUXvh4rPNfY5sSlK+UTsNvJIfmq9cvyVf4tBOL3cgocJ3ICFPym6Epj
         l0tfDhyxkuNrrijwWinAPkdw0jzo8sICyKKGEuz5/6cBstb64Sj9uICBy1+AtHBIs4Pq
         SExw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797696882; x=1798301682;
        h=in-reply-to:references:cc:to:from:subject:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Y51Su9cxdhwl1vfLtsPFrRjraE4qMNXYnTNK/+zCSpI=;
        b=WYWENRe3DCbJ60OMIo9O76lf8mM6STha8qPNm7qJHT3BNfWoR7bvcSX0zdetG0rzHa
         TZ94KBo8wN0P3rRLC0nZPMSSQly+sNLk50UVF8IU1SKnm9Oi3KYgC/mJY9DoEw3UVVE8
         AA7wP0lgQ+PKCVu1XNBZ48QfbjMVClQilBDppbgxpXJl5tp6ztVTOK0ReOBWlCiBJupl
         lHPwpEbkmBpE3L1kYPOpU6EdYB1An/GqdeHRaVvY247RKK22JA/gEr+sRLRbiLEGaIZG
         KbLQDR3IHkndGUp2FkHGato5PAI89Yg0Ey3aSb0qgbIPe1NUd1kVAtOgLIAqlqDhntZF
         lJDA==
X-Forwarded-Encrypted: i=1; AL+hErFTVZtPf5CXhfB9ivcLlrxRDQppqbQJIU1ruT1AbBgAiyNWdG7Zqv7zjguBZOuLcc138YTLwkn7MikKwjM=@vger.kernel.org
X-Gm-Message-State: AB4q+uGSYZCWFWC7DhFktr6rdn5X+1oBWMp7sEQ8MMstCsg7+8O6gytq
	+373xLtYP38Uou+IezJjbdRqGfi4dZy0aCMUK1bJTtE3gRHU9ui2VNsz
X-Gm-Gg: AZFdTZf9W9P/WIqIcNLG4lNoSqcqXbo36nvjfFZia3D1CMKSk57Otb5j4yF0sZCfV5M
	9jGiWQBgG0/MgpbaGE9xs3LgRpDYZmvYtDZxUuyckFYDb2VxBlInWMY3zksLh5M6fqJZS2wMEXe
	uo4biWFqIw4VbYzri/66uEmFV2qUOgwEXz6sN/B4r2waZMRup+AxnvwisCgB4/0HsU5MotUHade
	WikEeLvauX4iJg4ZvXyaZzGWY5SJPGQQl8qCygl3AeVs1HJOX/aSwqkCdJzuWY/ew8A0ge/WAEA
	S+JH95WZ4qS++DAPsYXuExx+6/L+3R327tEOWmmOJy1zTSpKqXC+zk0hU5V4SSsPR0N/SCZaWGC
	sZZBB+HLRv0rElPXXHZq3RXktM4lLJXWRo3BzhgdMeRC+sLZmB3AWT5+nvtOY6tvqUNoMoQI+Jx
	xI1psuyPi+Qv2T+NoJ8RAEzr1nfEex8zRJ1yC+Mjt7BXeKz7ISkZZUiALp9Q9KebB0EUBEqf/Ms
	Q3EpWQAV37iUBPGXv5+HAsy2eU/llPtqYXOGmp6ZWE6p1x1WCBEYPxirLkGOxFGKDigN9+uurY+
	dp4cKhgaGK2g7oHZWKIGxPGZP5KBQPXp0TS2IFZMWx/6kSTjbOyTgmfFWBE/VJBWfFaoHrBGj9S
	mr5i+rmLkSg7KXtdC6BUxccIsG0qcVmDbEP3KHJrE/Q1uMglDhZQy0xg=
X-Received: by 2002:a05:6122:17a1:b0:5f1:c887:a547 with SMTP id 71dfb90a1353d-5f1d8959813mr668204e0c.6.1797696881716;
        Sat, 19 Dec 2026 08:14:41 -0800 (PST)
Received: from [127.0.0.1] (14.43.72.136.bc.googleusercontent.com. [136.72.43.14])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f1d8f50fe5sm474781e0c.2.2026.12.19.08.14.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 08:14:41 -0800 (PST)
X-Mailing-List: linux-parisc@vger.kernel.org
List-Id: <linux-parisc.vger.kernel.org>
List-Post: <mailto:linux-parisc@vger.kernel.org>
List-Help: <mailto:linux-parisc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-parisc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-parisc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-parisc+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Sat, 19 Dec 2026 08:14:38 -0800
Message-Id: <DNOUCWVHB52M.320X6PB6RACIG@gmail.com>
Subject: Re: [PATCH bpf-next v7 1/2] bpf: Size the tail call frame when
 selecting the runtime
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Helge Deller" <deller@gmx.de>, <langston@galois.com>, "Daniel Borkmann"
 <daniel@iogearbox.net>, "Andrii Nakryiko" <andrii@kernel.org>, "Eduard
 Zingerman" <eddyz87@gmail.com>, "Kumar Kartikeya Dwivedi"
 <memxor@gmail.com>
Cc: <bpf@vger.kernel.org>, "Martin KaFai Lau" <martin.lau@linux.dev>, "Song
 Liu" <song@kernel.org>, "Yonghong Song" <yonghong.song@linux.dev>, "Jiri
 Olsa" <jolsa@kernel.org>, "Emil Tsalapatis" <emil@etsalapatis.com>, "Ihor
 Solodrai" <ihor.solodrai@linux.dev>, "John Fastabend"
 <john.fastabend@gmail.com>, "Maciej Fijalkowski"
 <maciej.fijalkowski@intel.com>, "James E.J. Bottomley"
 <James.Bottomley@HansenPartnership.com>, <linux-parisc@vger.kernel.org>,
 "Langston Barrett" <langston.barrett@gmail.com>
X-Mailer: aerc 0.22.0
References: <20261218212936.2353958-1-langston@galois.com>
 <20261218212936.2353958-2-langston@galois.com>
 <DNOFXE88JYT1.3JP5J0402DNCL@gmail.com>
 <6dc20064-e5df-451b-9b28-44ac9dbeacea@gmx.de>
In-Reply-To: <6dc20064-e5df-451b-9b28-44ac9dbeacea@gmx.de>

On Sat Dec 19, 2026 at 4:25 AM PST, Helge Deller wrote:
> On 12/19/26 05:56, Alexei Starovoitov wrote:
>> On Fri, Dec 18, 2026 at 01:29 PM Langston Barrett <langston@galois.com> =
wrote:
>>> This affects kernels built with the interpreter, i.e. with
>>> CONFIG_BPF_JIT_ALWAYS_ON=3Dn, when net.core.bpf_jit_enable=3D0, when th=
e
>>> JIT fails, or on architectures without a JIT, and kernels using the
>>> x86_32, arm32 or sparc64 JIT. Loading the programs generally requires
>>=20
>> Applied patch 1. Thanks.
>>=20
>> I bet you did zero testing on powerpc=20
>
> I think patch #2 was for parisc, not powerpc?
>
>> and just send AI slop as-is. Pls don't do it next time.
>
> Alexei, instead of dropping such a patch, I'd prefer if you (or the autho=
r)
> let the maintainers of the architectures know and ask what to do with suc=
h patches.
> As a maintainer of a "niche" architecture (parisc), I'm happy if other de=
velopers include
> patch proposals for "my" platform, since I can't oversee all areas of the=
 kernel.
> In this case, I'm really happy to give feedback or do testing if necessar=
y.
> All I need is how or what I should test.
> On the first sight, Barrets's patch itself could be OK.

you did zero testing on the patch and insist on people to take your AI slop=
?
Don't send any more bpf patches then. They will be auto rejected.


