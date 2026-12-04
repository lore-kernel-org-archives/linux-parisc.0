Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.15.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796409877;
	b=P5UGCeR/giwstwEd5ISJsWVpui65kzXwjPLl8qgwUR6wK3UiC3823Um4t73QLlWbymmE
	 6H0xWYpaOIXiPp/QgmQvVX8c0WGGSMAuuJ8rO0MWgDgZz8IqJoYvJ3o4fWnY9K9OlkZ5n
	 VbTG9drg2SL0qFqdjosjXYsAMlQ1Ks2Q3zGBV+6N/5+kcLq3/VvaKLFllm4NIKhfDbba/
	 W/nUfQebgXNDjc4DIEXvW+89JJ1gwa8Q/kKlUM5Fi/q2m5IW8UMf2SJQrgzV0ndhJWFjd
	 N8Si6tLmjmfixJypW35nZB1LyZNUjcVeWERtFKQkORPIwths2LyWkycR5E4Lx4J2GGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796409877;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:
	 UI-OutboundReport;
	bh=BvVLUZgfHqxwd3mX/H4HMCfN/juriLwIiOUkuvHq0vA=;
	b=EyWyS9RYbpAg2Ji7tlVh8Q6z+bYM3dp8VMCq8P1RUXtUsRX5WkNkSgtgjor2ZOP+X485
	 gojEAFkvJZz/J3B9x6iSopjpxqLPoLODT82sMBqQPn2tjbMHDCOojXMlpiqxEkxGWEb49
	 JekjDc3zvdYKfgLnp8C2ivQO3QrbzDve7X+HBTyd1dbE7PjTA+O2Tw45DxR5IGfIxYKAH
	 +0KqNlCm/hyt/i+/GleWGSt9ULQu4DlASVdReWMQidbVF1XcB3dxRneu4P7JdC30clcAT
	 yBzfFnKp9ceTp5JDhs5Cm4GyVrsacXuVYKgzmxz0KYSneWj4g8JG7e0j+0SPvHZzXQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmx.de;
	spf=pass smtp.mailfrom=gmx.de;
	dkim=pass header.d=gmx.de header.i=deller@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=nq+vJuLY;
	arc=none smtp.remote-ip=212.227.15.15
Received: from mout.gmx.net (mout.gmx.net [212.227.15.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32B99606A322
	for <linux-parisc@vger.kernel.org>; Fri,  4 Dec 2026 18:44:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32B99606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gmx.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmx.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmx.de header.i=deller@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=nq+vJuLY
DKIM2-Signature:  i=1; m=1; t=1796409874;
 mf=PGRlbGxlckBnbXguZGU+;
 rt=PGxpbnV4LXBhcmlzY0B2Z2VyLmtlcm5lbC5vcmc+;
 d=gmx.de;
 s=s31663417:rsa-sha256:oHIT1sJYPPubNbAebMCNmgYhfq+m
   eENNTTEGJHQlEEqa7koF0BMxLP/24ZeluKcybbaP8mQzqUTX8S0zqn/GFDzoDjXXvrg18TA6104
   Dfod8Qpx17k7eb89JB5LixBnA6Iz2b5e/ROH3o/1+krau2uU2b8CCnvWHqHP5XL97XditBvFxuR
   pUyP+AAAtCDAKIjydovmySLgTFgDiG2n+VmTaf9Faz+dRwe3OoZaPvLGTbBtmkH/+q+q6cqK9Rr
   iAEupexm/8ss36LNXE207AsQXySk9nFTdj7Go8+x6t9zd3jGRlfQxYCFRVlhYXy1RGGhlpEMLnH
   HLjdCkYbmUqy0Q==;
Message-Instance:  m=1;
 h=sha256:
   LaUw0xvrDx1DYo2orjn3QIMchshoBNh5WZCDeeBrop4=:
   tXr6W+wfIDPtNw45Tgm9qfrx8bTrVKF0MCxPZu94RNs=,
  sha512:
   Qatiy9axIq93fcEvM4Al976buaoQovFQhZPxM0lgDkNesSmZruDMDsmKLg7qpSbgLVekzcsnTIeEly7F0PKZ8A==:
   AFnz7fldEZ16nZFZYgMAVFS+9xH5EoeCakjP7PLXzXYYDldCGZwtJKeVm/Jccf6032gZBAMZcEwuLY20dCLvNw==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.de;
	s=s31663417; t=1796409872; x=1797014672; i=deller@gmx.de;
	bh=BvVLUZgfHqxwd3mX/H4HMCfN/juriLwIiOUkuvHq0vA=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:cc:content-transfer-encoding:
	 content-type:date:from:message-id:mime-version:reply-to:subject:
	 to;
	b=nq+vJuLYJqwXLsmBsc9nXugTYaRrCYv8RGDWuqaunBiDaXGCCefyOz9pswbquYtf
	 viEuN9IJsccxePHMaFUdKayfaCdOV8HBtjBFvtPeCZuQ1FVW5o6AcWSz1Z7/YcfnX
	 OvspJnAVwXfWwOq5TXt+J1SMeepx25prfSY1m7wpDwUxtT3zkKRXE5zlfdpUSZYe8
	 3LYWOYUHV59PlhMCTuN+7WRVTc3Lbm8jngTOuhLjslhYrKSUiXzTqso1x+zrgFxgP
	 nd9Y+ng04rbD9mwdlUT79QvJAwB3FxFjmx0FRzAb6jgRNvfFpf2nn/NS7ORgv/enh
	 eOnWfmAUxSq+qAZhIg==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx004
 [212.227.17.190]) with ESMTPSA (Nemesis) id 1N1wq3-1ybJ4g3PJ3-00sPBG; Fri, 04
 Dec 2026 19:44:32 +0100
Message-ID: <7daea703-f687-42c0-83cf-d7d12e5bf294@gmx.de>
Date: Fri, 4 Dec 2026 19:44:30 +0100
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
Subject: Re: [PATCH] parisc: uaccess: Avoid double evaluation of ptr in
 __get_user()
To: John David Anglin <dave.anglin@bell.net>,
 "James E.J. Bottomley" <James.Bottomley@hansenpartnership.com>
Cc: linux-parisc@vger.kernel.org
References: <axBc-vYxkagk890Y@mx3210.local>
Content-Language: en-US
From: Helge Deller <deller@gmx.de>
Autocrypt: addr=deller@gmx.de; keydata=
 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
In-Reply-To: <axBc-vYxkagk890Y@mx3210.local>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:mmneGh09gyzGYf/At9ZruUpReXqQBXcjk31Ds7E3Usb7RHjIgfj
 EvViMNmJWyIaImq96wxPkdAPUYxZljHvoMPKOysIIgsy76gsqpdQLcEIb3oV7jHH0Bez1+Z
 l1bvq+PAfReQr6oKAOsSBx2qnAPl4P2b3D64Cxt9g6yv4nNAV4tK1L363r/8CFQhMTcPu/0
 CGD3sztumiTCws4flqqQw==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:Z/rw3AaRbYo=;kL5Riw+LnuGZ4O3h8k/20YsfCMe
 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

On 12/2/26 19:01, John David Anglin wrote:
> parisc: uaccess: Avoid double evaluation of ptr in __get_user()
>=20
> In __get_user(val, ptr), the pointer argument `ptr` is passed directly t=
o
> both __get_user_internal() and __probe_user_internal(). When callers pas=
s
> an expression with side effects (such as a post-increment), `ptr` is
> evaluated twice: once during the load and a second time during the
> subsequent `proberi` check.
>=20
> This causes callers such as compat_get_bitmap()=E2=80=94which invokes
> `unsafe_get_user(l1, umask++, Efault)` inside its loop when copying
> bitmaps larger than 32 bits=E2=80=94to advance the source pointer by two=
 words
> per read and skip every other word. On 64-bit parisc kernels running a
> 32-bit userspace, this breaks select()/pselect6() whenever any monitored
> file descriptor is >=3D 32, causing pselect6() to poll an empty fd_set a=
nd
> hang until timeout (manifesting as cascading DejaGnu timeouts in the GCC
> testsuite when Expect spawn_ids are not immediately closed).
>=20
> Additionally, probing the incremented pointer can spuriously fail with
> -EFAULT if the original read occurred at the end of a mapped page.
>=20
> Cache `ptr` in a local `__ptr` variable in __get_user(), matching how
> __put_user() is already implemented.
>=20
> Fixes: 89f686a0fb6e ("parisc: Revise __get_user() to probe user read acc=
ess")
> Cc: stable@vger.kernel.org # v5.12+
> Signed-off-by: John David Anglin <dave.anglin@bell.net>

nice!

Applied.
Thanks!
Helge



=2D--
>=20
> diff --git a/arch/parisc/include/asm/uaccess.h b/arch/parisc/include/asm=
/uaccess.h
> index 6c531d2c847e..0c823f70a546 100644
> --- a/arch/parisc/include/asm/uaccess.h
> +++ b/arch/parisc/include/asm/uaccess.h
> @@ -55,10 +55,11 @@
>   #define __get_user(val, ptr)					\
>   ({								\
>   	register long __gu_err;					\
> +	__typeof__(&*(ptr)) __ptr =3D (ptr);			\
>   								\
> -	__gu_err =3D __get_user_internal(SR_USER, val, ptr);	\
> +	__gu_err =3D __get_user_internal(SR_USER, val, __ptr);	\
>   	if (likely(!__gu_err))					\
> -		__probe_user_internal(SR_USER, __gu_err, ptr);	\
> +		__probe_user_internal(SR_USER, __gu_err, __ptr);\
>   	__gu_err;						\
>   })
>  =20

