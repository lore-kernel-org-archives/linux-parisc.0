Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.182
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797871364;
	b=FCZghLG4ShTgE5AwbwYlQsLtk701/xPJg0fa7nJf0tgjS59QKGj6TXX8e2LVU6KRdsUS
	 Pw4eK6pEmPSLDVfQRsIMaPuQD9rbr4pVUobJB4+rXkwJfxq+gVSwgvHQrxiRNB3H1Bg1F
	 hczzXATvCWnUy2A5i9rPgT8EFiuCFK+ucB+h2F7v+kH47ecKFQEzug0ZYMMufXa4EmH5z
	 uIomWOlCbScXmrzi9FHBLHULETWWUhy87VANzhWvGjMBrTLwQtwSfK2RpmDfaciuVdBH1
	 XsgIG3fE1roMycXHKuHjVzhhn/WqgpXW9knWCSXeztRlBOUYwujgGi8pSc20am1CkwQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797871364;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=xwQsdgja260JJUMNzSH/1+8FOQ9Fbyp+A8Yw4tKaK4Y=;
	b=WmiUFu1jBidqNH9hO0JcOl9dBvXQCu1tyzaMmi7vrmSPJFzXhGbG/hf+lXNe4oDGPbkS
	 j/8/ssAolLqOoEhDJj1lB+YohyCfVbpBWG+LcZcGK9+NV4WnfffdeXPur2bSAyM9+/FRw
	 DZWV8qYRfgHOQSiN84LWjaIZEuTY25ubxNDGA/UPWjjF1lPY2QxTSN/hIJ9rVSlRut10l
	 LkaQ4JEwiLlVqriFhsEyzrpCHTUJKmTf77bJwiU78Rb95PfvTdNtBkjmxYCTlMlfN74X3
	 6biQcF5XcLf6CHD2oqiQJ5XqmmLxc7Vpe39LcARubbUIjoTrt9e8qCZ0WGNsSiw7IpQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=galois.com;
	spf=pass smtp.mailfrom=galois.com;
	dkim=pass header.d=galois.com header.i=@galois.com header.a=rsa-sha256 header.s=google header.b=TTG3ZO3Z;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50A68606A330
	for <linux-parisc@vger.kernel.org>; Mon, 21 Dec 2026 16:42:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50A68606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=galois.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=galois.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=galois.com header.i=@galois.com header.a=rsa-sha256 header.s=google header.b=TTG3ZO3Z
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-38ab58f2d41so3247276eec.0
        for <linux-parisc@vger.kernel.org>; Mon, 21 Dec 2026 08:42:44 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797871363; cv=none;
        d=google.com; s=arc-20260327;
        b=jM/hGQrkcPGk8U4HlCldFYOZSrR6ygZ6vsC7E4SQIxo58OZeXpJfTc8WAlWoYxDwXg
         1LttVpfsLHlYrhTbNRc4EyKdbsdFyFu1RYLl/uNIgEZ18pwd41sMi5P2G5ImxeWQDJxZ
         7ww9ZFZf4x1Q5Ipp+frNSZhnNHbypCk1GbzwQ2s8BsjA478mv/G1wi5O/tvgfoDl07/z
         zcKuo065zA/9D31zg3d5BcUdDEzT1BX0Ru0mSEI/QTSJ/67Jkruxks7MRJlIfT51u5yu
         XiJCmNaivWZCDiGJowjn4SKWglGPtzepObtO9tQlCUsoUpV+eBZLM82i/kL8xx2A1H4J
         kPPw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=xwQsdgja260JJUMNzSH/1+8FOQ9Fbyp+A8Yw4tKaK4Y=;
        fh=QnzL8qUE+1oNdO84+CEUG6HyfgMazkOU9E5rWqJaitw=;
        b=Mq3ur0XG7HtmNfR+cxLgIx8vgJvK8KikcPmZlk/YqGmIzZuG1GZGe1vlvNgSNIswbl
         0XgKrIfMg3yu4iVkmyglET5CekoJt2nxNTEb/y1jtz5DROzJdAOSba6U6SnnA6fHNY13
         kaZaLF1lXN9eJ6jozDVUG+GVNwZz+i5dFKMqgavhzR+SsTi+J+rb4a0yEzRAthONYeEw
         ZN1BaOEnSk+Pm7w3ESzf3BiKQSAyDX4+bKIrm8g7wHUSfOnmnyKlp/99rE2JC6rShRCG
         0d+voXJzypjBNOMxIaI0nKwd0Nl3wYq1I5i45gozT9aZsOCJB8mlqIcKfYKYMjNHjq5M
         EnNA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=galois.com; s=google; t=1797871363; x=1798476163; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=xwQsdgja260JJUMNzSH/1+8FOQ9Fbyp+A8Yw4tKaK4Y=;
        b=TTG3ZO3ZqU+hns1RKHr9mCx7Rw3zyJE55qItv87D3pFnqOV8oJSeqdYZOPYx9Sa8ub
         M2o/yQeZ1YbA4PIKM6E23V/d2Ct1fG26BbWNK0y+pjtrDsJR6ObOMdjhcGrF1ZEJkEsy
         vREtphCa4ELjizHiEyMilSsxKirTViSN6rxZwvfZyE+Occ4ztD8HBYb/gL05sdI2X67R
         LVaG5kgnMKsd4XBE8gp6s6EWI6dsb3AB0utvxxsxOWu09WLS6+fUPkne5m6LTkF2dXvS
         Dfuk58qIRUEQiPgyZd5O/JtKs+BIGxHhefqy7UfdPLj+jX1DQDE7u4RlCzYQ1WwJnKfS
         cTNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797871363; x=1798476163;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xwQsdgja260JJUMNzSH/1+8FOQ9Fbyp+A8Yw4tKaK4Y=;
        b=LiBRN0AkwBZ2zI1N5xZt6mmK/2n7fAN//fiETlGfOyvFJvMgpZHKfLa8Im+SLvRVH+
         Ryx9/v+80x0PeDXXKruhBbE8eKldcpsHQGGAS5lt62nWReoCbOgkqi9k9akH/ylIdU2z
         AD1xA3ATaH9O72iHZY9tT1WvA6vDmC9PhY3+RLKTVfZFf3PM/7RGSC5/fM69Wy82jjS2
         o4V1P7FclE7j2cTBEW15H2P2sSwjmVVWIInbjtFA6cRk4LMXW3d9KSLb3B5b4+EYeefc
         gFUzC6JXTrEHMx5BTe6qYbNpn8N+x4SUIH8LEuWClz2/8Cj1BKG6W/y8c/1Q8Y2W6uq6
         Cacw==
X-Forwarded-Encrypted: i=1; AL+hErGddMpIziek+C43al30tuY7wJra3DN4TdC1D00UoDkzlWmE/xSrqV/5wZPbmsbVKEWRqyhr5HJ+e5wH2fk=@vger.kernel.org
X-Gm-Message-State: AB4q+uHYyJNbPGn2BYIlZpthzsdseEPNV4P4/iZsSnNKkqutS1wZLjgF
	SzNqQbxx9Jv2hMe51m+VmSteHh/C0csvuL/4gmjerhq3cPDn6VIXfOz7g8iBmWEZvI6w3KRXe7Z
	pqCEKu6+5Zu2l52sOxKKOrdD3O77sVgXkPYR3iQ1AIw==
X-Gm-Gg: AZFdTZcuSm/wefJKUricdBJU8iz0XTOvhhut/q8xrrbQ5A+qQ7PoH7WGRu/5dVKlsDC
	8FmC21HfbAPYAlViD8PB5eKKe85BDKhKZytEzSdqyDA0H7Hbnu/bpoYXfzlmY1Dedl9P3w18M0B
	unreKNQWsQAoSqkdiUVKw7eJBDhJzVNA09zTV2LvKS6IW3cW/dIhMWSYGjIjto+yBYsKrhdCSMF
	JWsobzKXiZLfFdwERm/qre3H77NHIEnQ+xkjT4BBSQGn2HvWcjZn6SFdHv+75OdghNMoH9v2BAz
	9gV0v2zLiUSjeVQkIT+eYcptI4VHxjWBaVBR7osKQeFDvKF7/J7R322Mqb/2XzQ/HE24Km9liQK
	X3rFN7jsjucmIUSICR8GxBSWryTNpmQevDnPkkSMCCn0vppvJrbIUlPTUz685WA4bL4oNMLwh/C
	DWq8pDwjbINzYkTez8nuaiAoN5b29SFWpFSU1UCNeQXSUo1rqjG3T6UtVyF0I3SdzP+WycbyL6W
	Z7m86CUpy4JP0OZSoIAqTkkmlNDrA+job3jFV+T3Q6DHNIszq6LMaeBtkHz28WXmDOHd7SqS01x
	biro5YPgcia/SGWSbB6fmKFVDD4HGn2Y0aZq6B7C+7i7vZMJB/+ruC2h2Th/CWxC6Jod8LJnUTu
	rt6V8CVd8LfgxTMZUY3y+VQnhxmAckdWtjERHQVbwYw==
X-Received: by 2002:a05:7301:e04:b0:386:b5ce:4627 with SMTP id
 5a478bee46e88-38a9a4d2628mr11352628eec.30.1797871363152; Mon, 21 Dec 2026
 08:42:43 -0800 (PST)
X-Mailing-List: linux-parisc@vger.kernel.org
List-Id: <linux-parisc.vger.kernel.org>
List-Post: <mailto:linux-parisc@vger.kernel.org>
List-Help: <mailto:linux-parisc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-parisc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-parisc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-parisc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261218212936.2353958-1-langston@galois.com> <20261218212936.2353958-2-langston@galois.com>
 <DNOFXE88JYT1.3JP5J0402DNCL@gmail.com> <6dc20064-e5df-451b-9b28-44ac9dbeacea@gmx.de>
 <DNOUCWVHB52M.320X6PB6RACIG@gmail.com> <0bc95cb4-3894-439f-a03a-e5363a9173eb@gmx.de>
 <DNOV5LDHHUQC.1ZI8OSY3U6YKK@gmail.com>
In-Reply-To: <DNOV5LDHHUQC.1ZI8OSY3U6YKK@gmail.com>
From: Langston Barrett <langston@galois.com>
Date: Mon, 21 Dec 2026 10:42:30 -0600
X-Gm-Features: Aa3M54ppoB9yU5PJAXKG-BizWmoUxxTp_2aPyDC4qZNvT3G7WJD7vpyO-VECKAQ
Message-ID: <CAJgWQAo7CJkrMSDajSuYu1M5rmH7DPU1o9VaiGK6L4LA6cdOqA@mail.gmail.com>
Subject: Re: [PATCH bpf-next v7 1/2] bpf: Size the tail call frame when
 selecting the runtime
To: Alexei Starovoitov <alexei.starovoitov@gmail.com>
Cc: Helge Deller <deller@gmx.de>, Daniel Borkmann <daniel@iogearbox.net>, 
	Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>, 
	Kumar Kartikeya Dwivedi <memxor@gmail.com>, bpf@vger.kernel.org, 
	Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, 
	Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
	Emil Tsalapatis <emil@etsalapatis.com>, Ihor Solodrai <ihor.solodrai@linux.dev>, 
	John Fastabend <john.fastabend@gmail.com>, 
	Maciej Fijalkowski <maciej.fijalkowski@intel.com>, 
	"James E.J. Bottomley" <James.Bottomley@hansenpartnership.com>, linux-parisc@vger.kernel.org, 
	Langston Barrett <langston.barrett@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Alexei,

On Fri, Dec 18, 2026 at 10:56=E2=80=AFPM Alexei Starovoitov wrote:
> Applied patch 1. Thanks.

Thank you for your suggested fix, and for the review!

> I bet you did zero testing on powerpc and just send AI slop as-is.

I understand the concern, especially since I clearly used a lot of AI,
as I disclosed in my emails. You're right that I have no parisc machine
to test on. My v7 cover letter described how I tested patch #2 using
QEMU, including that I was unable to test 32-bit:

> - parisc64, QEMU C3700: I could not develop a reproducer, since parisc
>   has no KASAN and the overwritten bytes, in the frame marker of the
>   JIT's caller, had no visible effect. Instead, a test-only check in
>   bpf_test_run() fills the slots below the stack pointer with known
>   values and checks them after the program runs. Without patch 2, a
>   target that uses all of MAX_BPF_STACK and loops with may_goto
>   overwrites them, both run directly and tail-called; with it, they are
>   intact.
> - parisc32: built only, since on QEMU B160L BPF_PROG_LOAD crashes in
>   bpf_check() with or without the series. Both parisc JITs build
>   cleanly with W=3D1.

This may be inadequate, and I would not be offended if the maintainers
decide not to accept patch #2.

I provided patch #2 in response to a bpf-ci review; perhaps it would
have been best to just mention the parisc bug in the commit message. My
main goal was to report the bug fixed in patch #1 in as actionable and
constructive a way as I could.

Helge has asked me to resubmit the parisc patch separately, so I'll do
that as a v8.

- Langston
