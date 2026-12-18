Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.17.22
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797634469;
	b=XR/592/tQt1pZRkW4uu1jwBhgQp0MaAJXoL+NAmQFPXv0SMWZr24mkXrDUboLyL1Inmm
	 sSy2HeXo3rCrIkkK/Uix4GxZEF5SC52/jykK/bB7hgiUrMwg3YtOWGonP5m1dM3dv2OUs
	 /7fif8RWP2onoHVEFuDPi0SPVy1H3zJGdAeySnrpfIapcCGaN1ZK3QUd1LiVbe44ohlVN
	 QMNQV7yMpLNcI+D7sUHT2iLwgMh5ghvK5sBDToghA2NabT6hhMYnpFCa9HZkeGdGZCdDb
	 DrW7WybrsA+ROWLwmFJyVjfU1kFMZHa9MEXg/8eZ5iOo1AX46HMl5eTIPodmrM4fjHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797634469;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:
	 UI-OutboundReport;
	bh=Osx7U5ETjU5wv48xmMugrPya0ffvw4Pt/1ygPlBEfrU=;
	b=WXe0KsjWBv9gp3XQ1dKkiblKX0V6QdGF0btRJrdTiaDtYlXadLbb0qBRa/ef2QXjpA1T
	 8zkywvT+zA3aoiKYAgT+tHZFu8qFEWQWcqs/3Ius1rUK70TaG5oVKd1zAlFtXxkS3qqBe
	 UIgOvJf8WwMbx46Isvj2CuP0TdteXmjmhVNLUiFQg0yHkIAIchIj+J6S8yZghwAwrWqN8
	 1NzgSRYuYR9FS3Ii6RETEWgcbGuUd/Pnqp2A2op5FXDMISp+gL04kwv2gNEhbPsK2bNvL
	 iWT5N/0/gLNaCwuFI1QPC7Fw6W0+4UT4ABZve1GE7Ir0w7qDHtWfMCgSgDYquYVVxTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmx.de;
	spf=pass smtp.mailfrom=gmx.de;
	dkim=pass header.d=gmx.de header.i=deller@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=ixeLRrCp;
	arc=none smtp.remote-ip=212.227.17.22
Received: from mout.gmx.net (mout.gmx.net [212.227.17.22])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EF71606A32D
	for <linux-parisc@vger.kernel.org>; Fri, 18 Dec 2026 22:54:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9EF71606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gmx.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmx.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmx.de header.i=deller@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=ixeLRrCp
DKIM2-Signature:  i=1; m=1; t=1797634466;
 mf=PGRlbGxlckBnbXguZGU+;
 rt=PGxpbnV4LXBhcmlzY0B2Z2VyLmtlcm5lbC5vcmc+;
 d=gmx.de;
 s=s31663417:rsa-sha256:BEba50Q1xwLE2L+V2Imq0G+aNL/v
   2NW3FgLQbJa8ONOnBPtOGVOxs2FHz31az2I24O8Y+RUzTQAO/mKRZSKxtbcr+tz7Tw04GSM2Oa7
   ZVn+sx1+RC9bB5WwIs/0ErVKD1C2ood86MNKhXmWEwxzluwRrJCPrO2/JR7d4LWDXWmrVM0PeBB
   ShdMyRsZD2dMroq/5IA8ITBGSlDZD35WoZRX+hzfa9EbtXk6c9yoj0IqO9l5HQkKopq6zHnLa/Y
   4MVwohAdgjgcKT1RrGlPt2tBRbWEJQQCzfdKPc7GdB78gW3GslUWUhH+dj2pKiCjPSVBGiygd65
   VxuWPyItaAnqqQ==;
Message-Instance:  m=1;
 h=sha256:
   afP2U0mxbH2MOCt8I3ZQgl7QDJLdUKu8Dq2OBta2XlQ=:
   8qLd6qpjycvjUOZcfk+vkXRAB4vdcwCpGmsTcWjLROk=,
  sha512:
   dvf+zF7N3d6i2ftiv/gKNanIv2Q+u22mzKymbhC/1HMelhNMH35uYDQ2l9kuRDt2BJ64rgE5WYYEI5UVuz1DUQ==:
   QNf7M1mjk7GDmFFurrEXSKFKYSFHXguXt5iRpmOz81fWHg0iZRmV55N2E8TFU6JmDezW0Dbg8i195hGEELUEdQ==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.de;
	s=s31663417; t=1797634462; x=1798239262; i=deller@gmx.de;
	bh=Osx7U5ETjU5wv48xmMugrPya0ffvw4Pt/1ygPlBEfrU=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:cc:content-transfer-encoding:
	 content-type:date:from:message-id:mime-version:reply-to:subject:
	 to;
	b=ixeLRrCpqywQaWVgVTp9smlTI5wnBCd8HrWFlqUbGyTu8BvPPMU4izqUG4e4aFJU
	 aTvqGjCHyhLOUCZ1xgI6+0xejXOcalSekiGORXlyRdcp7Ba7iuydm2ZXS8/lq9PTv
	 B5AfnZ7GTCX6+yN8lRF4egpT9suaRdsw4MEehig8v2krcira4hQXTW4QVwe9U9o9m
	 l1HYw9GH5RCc9GGj2AvJPzZosTvnhUhWrqjEY5eFKLsh66L/i1R9X6d1iTgYP92Oc
	 jm3VCUlG2Mb0hQzNOWdElcAUcWOHITa+LU7mB5vCb3+49dj/5udfEyQ+xzCCnQVTW
	 wj5iXIihxpVTBwgZqg==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx104
 [212.227.17.168]) with ESMTPSA (Nemesis) id 1Mt79F-1yXKh236z3-013iYj; Fri, 18
 Dec 2026 23:54:21 +0100
Message-ID: <0231849c-40d7-4d97-abe3-a6ab52e2d60f@gmx.de>
Date: Fri, 18 Dec 2026 23:54:20 +0100
X-Mailing-List: linux-parisc@vger.kernel.org
List-Id: <linux-parisc.vger.kernel.org>
List-Post: <mailto:linux-parisc@vger.kernel.org>
List-Help: <mailto:linux-parisc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-parisc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-parisc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-parisc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] fs/exec: Fix off-by-one stack expansion overshoot on
 CONFIG_STACK_GROWSUP
To: John David Anglin <dave.anglin@bell.net>,
 "James E.J. Bottomley" <James.Bottomley@hansenpartnership.com>
Cc: linux-parisc@vger.kernel.org
References: <ayVgQo6YuEI-dj7e@mx3210.local>
From: Helge Deller <deller@gmx.de>
Content-Language: en-US
Autocrypt: addr=deller@gmx.de; keydata=
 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
In-Reply-To: <ayVgQo6YuEI-dj7e@mx3210.local>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:cuHqMERFkgVY1uh/7cPDJNvAYpvgSHmkxRKGfj8P1Vxw/zdVuAj
 NOJVQOHIb4x4yLVFXnZnqOfH9ZDoXxGt5nnPSGbOAlP1tWcaBR2uaGYr9QB8RUzGegxxkx7
 rYDpCDOzk48FSuDHHfwpzI+DuZi6s7tFM3aJhHhKIjRHeDxYaVTnxk3L6VuN+L1hQ0ta/tB
 HTM+JPeMMeuo5284E1dkQ==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:+nL2IPrNXPY=;KZLlo2XYKWjavLMMm0RPlWnREmX
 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
 Y7REdLFOOm3G0fixxtvaBr9oJFu4SjKy8gHNQ==

On 12/18/26 17:33, John David Anglin wrote:
> When executing a binary with a tight stack limit on architectures where
> the stack grows upward (such as parisc), setup_arg_pages() expands the
> stack one page beyond RLIMIT_STACK and kills the process with SIGSEGV,
> causing the glibc test elf/tst-dl-llp-stack to fail:
>=20
>     (ulimit -s 132; /usr/bin/true); echo $?
>    Segmentation fault
>    139
>     (ulimit -s 136; /usr/bin/true); echo $?
>    0
>=20
> expand_stack_locked() takes an inclusive address inside the target page
> and rounds up to the next page boundary when growing upward:
>=20
>    - Downward stack: stack_base is the lowest byte of the stack VMA
>      (vma->vm_end - stack_expand).
>    - Upward stack:   stack_base must be the highest byte of the stack VM=
A
>      (vma->vm_start + stack_expand - 1), not the exclusive end
>      (vma->vm_start + stack_expand).
>=20
> Passing vma->vm_start + stack_expand points to the first byte of the
> next page, causing expand_upwards() to grow vm_end one page past
> RLIMIT_STACK and fail acct_stack_growth() with -ENOMEM.
>=20
> Subtract 1 so stack_base is the inclusive upper byte of the desired
> stack VMA, clamping to stack_size so stack_base never precedes
> vma->vm_end - 1 when RLIMIT_STACK is smaller than the initial stack.
>=20
> Reported-by: Adhemerval Zanella Netto <adhemerval.zanella@linaro.org>
> Signed-off-by: John David Anglin <danglin@gcc.gnu.org>

Acked-by: Helge Deller <deller@gmx.de>

Thanks!
Helge

> ---
> Changes in v2:
> - Simplify calculation to `vma->vm_start + max(stack_size, stack_expand)=
 - 1`
>    instead of branching on `stack_expand > stack_size`.
> - Clarify commit message explanation and note that this fixes the
>    elf/tst-dl-llp-stack glibc test.
>=20
>   fs/exec.c | 3 ++-
>   1 file changed, 2 insertions(+), 1 deletion(-)
>=20
> diff --git a/fs/exec.c b/fs/exec.c
> index 3f301138e65a..210a84abcd2c 100644
> --- a/fs/exec.c
> +++ b/fs/exec.c
> @@ -707,7 +707,8 @@ int setup_arg_pages(struct linux_binprm *bprm,
>   	stack_expand =3D min(rlim_stack, stack_size + stack_expand);
>  =20
>   #ifdef CONFIG_STACK_GROWSUP
> -	stack_base =3D vma->vm_start + stack_expand;
> +	/* expand_upwards takes an inclusive end address (last byte in VMA). *=
/
> +	stack_base =3D vma->vm_start + max(stack_size, stack_expand) - 1;
>   #else
>   	stack_base =3D vma->vm_end - stack_expand;
>   #endif

