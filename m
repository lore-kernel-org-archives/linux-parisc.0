Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.174
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796082281;
	b=mKs9QrS/K9VpCtiqIJc7XNrjH5pcCzQqF+IUFwclIaOt9p8VfS7ZzNOuo37WXGXzS001
	 A0WSjn4VK/8OuSXH7Gc5Wp2+scFB0hNEYPzrNqbSWw6NV6GBsnezpFT2jUKvJAR6bE4nR
	 Na5euyZGF21kq5yE1TZOHbobVPkGB2I3Un4Xs2ZRTDqXkKy3wQ2G2AlieFa8+jWdCmwFt
	 uHoZTw4/We9p7YzCETG16OFTMnNKEERx+iGdQXvO1rc3uYvguGxDouu5+cOeUGEyEflxr
	 9WgKY3mYkLGu8jUtBnmA7ciNCw9lQJUiyrJu4HeCLf+IVKdm7lFuZ+t8FzM4ViCjzpw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796082281;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=KfS927VV92vV7uKeKbGdPQpsynqew5YNIj8a0bYfMM4=;
	b=PCMm3i6T4e2qvWYIKx6pAFjzhvdixmICvcOtyr/XYSJVTou4uAW3jGaK/BiG6Gyej6BC
	 Olq1yoHJ/eFQfXLCWcE7P4LrPXRiYU6vBwK5XZMJjfq2aCr50D/8ARyeIP8NqrILVlA3F
	 Ms9k48BOZdIPSltJ6A/QtukcKOBg1APro6KDE4ESDPYmCXu+AF027Nu7mwPEZHAu/OMR/
	 ml9Yw9niUOOzKKgq9wFojZLtjb1PrHF+JdHdaA8mR1CmrhZcu2akF9khjDN7K0BW6NmGX
	 Q/QG9LHP0YHX1jF6p7vSk4GblxtrhxFzJD6ngj/kC6ivAWha2Rmk2C/DGjoM0M6dYuQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=QJ3M0gkq;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.174
Received: from mail-qt1-f174.google.com (mail-qt1-f174.google.com [209.85.160.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4EDEE606A31A
	for <linux-parisc@vger.kernel.org>; Mon, 30 Nov 2026 23:44:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4EDEE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=QJ3M0gkq
Received: by mail-qt1-f174.google.com with SMTP id d75a77b69052e-55c7445cf85so2440711cf.1
        for <linux-parisc@vger.kernel.org>; Mon, 30 Nov 2026 15:44:41 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796082280; cv=none;
        d=google.com; s=arc-20260327;
        b=sNsEh0dO4R8MEMtERxXo/v+0M3lyA3zf10nBQmQbVhMy9SNe2ijHweqZc50hUlQ+l6
         NfbLBcuwPGFMRFmyD13iu2OcJngzcqTOeMHSfNsWXY82Oh2+y+5rMtl8jS7IYQQPMQt6
         XFvmDOg++nwzTEaBSmBqPnhII7mikkPsjm7oEi03AkSHaulFVLDcj3/K+K9qUD6WV/ZG
         n8jiQ+4qYS3l8Gs58BIb56NU2iULgXVRcSGZLe8YfpqRGRYqIIEsi+r/RdDVLq7Q2o6M
         cHJV3nxqb5n+/H1G4rvvpxfsEpJhdplLRKDWfYc7bZtgdS3ZN97s4Z1zsIPnkPj1/C7R
         Nznw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=KfS927VV92vV7uKeKbGdPQpsynqew5YNIj8a0bYfMM4=;
        fh=imR17MuxZSfsLH+D0BKiDlBDQ+ojYTdmbD3mb000QaQ=;
        b=akMhd8Si+vIetCOqtMi32ReQZWm3NZfzixQP076tQZo0WTtmpTioHtk2pwTejbmrjd
         SxHw6is24xYuMCs0pgR3e3fE62yCKXblAqKHRe7pMg0EwWMGWWbjAIFY6gfbd3SWD4S/
         8/WPJ1+5IiAsFkDl/E94+A6MFusY00SvPhpkEysK+tO8nGSPXeBUzd2Gwas9psv2iQv4
         /bTFJa8OZUyMB42aBNT1WOBBJ6isHZQye4OHq+mhcONwuzeeGQSbrbuPYP/aAtDibKyw
         SQduWcBKt8AscKpK3iomw95/GdlHHAFRKIu5huunb5O5muGb0Sf3c0KkO5uGoWRpRVmX
         qHfg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796082280; x=1796687080; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=KfS927VV92vV7uKeKbGdPQpsynqew5YNIj8a0bYfMM4=;
        b=QJ3M0gkqCjVEbZcKACMaxQtWHEEBOA/3Qttl74jaHYfMr24khVeAyI8xpwRYABj0TX
         hba9GAz6n8GS+FxgMwNLosO8BT2sHfHnZn/o4518tyQ6s3hgVXCPG+SJJcSQAitPBv5S
         vJBoGi7FVhb0NiJxKBntmkkk7WgeXK7nxjZETAZSQ/W1fmL0oT15r6wR6Bvon/o9NF9M
         Z/dUucCrh15KgDOkL8/XUZ2N+wWopa9MhXR8De1rcqvwMGbN9xIR9kj33SDDaerLtV1J
         UHulPdEFs2LMe3n3tYYQKMq0cUml8epn7mnq7YbSjJak8RZ52n+beoLRnpE7z0ZwU82S
         RwXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796082280; x=1796687080;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KfS927VV92vV7uKeKbGdPQpsynqew5YNIj8a0bYfMM4=;
        b=2RCuYtYr/dXBEH6lbEl0QCLj4V2b5AEQ/0BS+IrJgjhtctE0VTzl83PGLhKknUtBuV
         14ZnEziWeRijW2vlaxu3nB8UG1pUne9BG+4V6HKYfuvy0hqfparDR5lcuy+Y5ziJZJdt
         VZDa9jOkZd8wsKqWWkfHjot2U6MEXU6YIF+xmUAIEvaxwWMxp86bQI6ygavEya7ZUbXV
         LTMeVCl02oa5Ao9d0+wD4BDqcFvWjEh4Np8uHi66OgkG0EWRH9kztPi/5EDD/DHAzYmI
         cc3RS8Aa5xwNHSgzDognMtKTO2DCKz55MEaamQF0QYtJ1I3xPDw8pKOOUeCBhG6LmDSc
         5PTg==
X-Forwarded-Encrypted: i=1; AL+hErHqfThkKm7T5M4PgW7os1wxl2Xk8fwIrmD9kVTAWYSxt8I78h7uYCbvEbeKFs+JhwP5f3s9TECqLTlkUAA=@vger.kernel.org
X-Gm-Message-State: APuU4Z9vmupZK8oBrLka+hhwmle35G7pUxITmZlHkoEuWM6rnfPFCz6N
	4BcCZposQmE+DGeoMw116fw378gkbk/BIkjex67iFiuq2fXXubBaLJl4h1QTUmBC0huTFM7WQp8
	teVH/mpxIOC6A+Dz6Z3KsLmV7qR1eW/nGKCQKoz3w
X-Gm-Gg: AZFdTZdDEH7m7mmMqIwRJ59DdK5Bli6K5sYT6CMyOIKpPuzljtF3r/XxvFcGxdDaX8T
	RhsjUbMjL4+LgNOYQtAjE697tVqOi2iPTmPLDCbFIOGUQidOQUMbjIBRHesaw5vID8rg4fEEhXf
	3SHgMNaNrrUvE2gpq7CtwRCRFwwgka/+SMW9+0MZZyVHMylqyFc/YYpHQmFINbTxTW9+UzYItQc
	vi3IOchSrGLZ0DpZ9KZvh2D1/jwgRiNRz6tYf+gfu/s44SJkd0PVDfYUxbJIAM4fK7wU+UTLmgf
	Sat9+KPyjjF1P777W1RSMk9ICXEuQCOcKOUgttr9ZyyuinMrXAREZ5sV8Yq6eJAxp8CPg8dw6Cw
	z2hyOI8bPPIqkGoIJztiv2WlTT+X9dNJb415JpLHwjm3cn7270qvR/33sbuBsB7pjDLAw4fapc2
	AP8O0Db+x0FkyS
X-Received: by 2002:a05:622a:1e86:b0:536:3ee4:81cd with SMTP id
 d75a77b69052e-55d88127bafmr168786401cf.4.1796082279645; Mon, 30 Nov 2026
 15:44:39 -0800 (PST)
X-Mailing-List: linux-parisc@vger.kernel.org
List-Id: <linux-parisc.vger.kernel.org>
List-Post: <mailto:linux-parisc@vger.kernel.org>
List-Help: <mailto:linux-parisc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-parisc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-parisc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-parisc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261006-dynamic-succinct-woodpecker-a36c7f-mkl@pengutronix.de>
 <2f6094ff-f585-4b8b-8c25-20c11d1bfc7d@app.fastmail.com> <CAP-5=fVt81pYz_EXj+QNG+hFGomb-xcpm-6=ZNzNm+c2sbP6UA@mail.gmail.com>
 <b2a50293-d6f7-41eb-854c-c43bc9874ffa@app.fastmail.com> <CAP-5=fW25k8uOeamGRhwbFUUZ8D0D1n5YK-NFF7_2JMJcGOsiw@mail.gmail.com>
 <20261019-rapid-loutish-porpoise-ac4efb-mkl@pengutronix.de>
 <20261117-refreshing-convivial-chupacabra-60bcc1-mkl@pengutronix.de>
 <CAP-5=fWKo4QwAc2Ozp4ScvDdF4eKj_J3Ba06Sd2af=TwyHJO4A@mail.gmail.com>
 <20261117-spry-slug-of-completion-0e6548-mkl@pengutronix.de>
 <CAP-5=fUKf7631fhmRLjVJXgKG1mm79vC5xSE3ZHm0XZMXo4=4g@mail.gmail.com> <20261117-slick-limpet-of-sympathy-854a75-mkl@pengutronix.de>
In-Reply-To: <20261117-slick-limpet-of-sympathy-854a75-mkl@pengutronix.de>
From: Ian Rogers <irogers@google.com>
Date: Mon, 30 Nov 2026 15:44:28 -0800
X-Gm-Features: Aa3M54qPKjYeuuBWWZL_PCJ3yzcMRSoq6U6mLoTqhdRIfqzttWS5NJFMcCNtbeM
Message-ID: <CAP-5=fWTbxf--_o5gnZmujcf0CuysFXej6d3xRtB3H0wsFTQ_w@mail.gmail.com>
Subject: Re: [Regression] [PATCH v5 2/4] vdso: Switch get/put unaligned from
 packed struct to memcpy
To: Marc Kleine-Budde <mkl@pengutronix.de>
Cc: Arnd Bergmann <arnd@arndb.de>, Thomas Gleixner <tglx@linutronix.de>, 
	Stefan Kerkmann <s.kerkmann@pengutronix.de>, 
	"James E . J . Bottomley" <James.Bottomley@hansenpartnership.com>, Helge Deller <deller@gmx.de>, 
	Andy Lutomirski <luto@kernel.org>, Vincenzo Frascino <vincenzo.frascino@arm.com>, 
	Arnaldo Carvalho de Melo <acme@redhat.com>, linux-parisc@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Eric Biggers <ebiggers@google.com>, 
	Alexander Viro <viro@zeniv.linux.org.uk>, Christophe Leroy <christophe.leroy@csgroup.eu>, 
	"Jason A . Donenfeld" <Jason@zx2c4.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Nov 17, 2026 at 2:26=E2=80=AFPM Marc Kleine-Budde <mkl@pengutronix.=
de> wrote:
>
> On 17.11.2026 14:15:06, Ian Rogers wrote:
> > On Tue, Nov 17, 2026 at 12:27=E2=80=AFPM Marc Kleine-Budde <mkl@pengutr=
onix.de> wrote:
> > >
> > > On 17.11.2026 09:46:55, Ian Rogers wrote:
> > > > > There was discussion and I learned a lot about the nitty gritty d=
etails
> > > > > of compilers, optimization and UB. But the problem is still in th=
e
> > > > > mainline tree. What can we do about it? Is reverting an option?
> > > >
> > > > I see the config option was picked up here:
> > > > https://lore.kernel.org/lkml/179423891136.2093942.13129678709622655=
290.tip-bot2@tip-bot2/
> > >
> > > Doh! Thanks for the pointer.
> >
> > No worries, sorry for the regression. Have bugs been filed against GCC
> > and LLVM regarding this?
>
> Not from our side.

Hi Marc,

I looked into this further and filed a bug with GCC tracking the missed
optimization on targets with -mno-unaligned-access:

  https://gcc.gnu.org/bugzilla/show_bug.cgi?id=3D129182

On ARMv5TE (and other strict-alignment architectures), GCC spills scalars t=
o
the stack and generates out-of-line 'bl memcpy' library calls when taking
the address of local variables in put_unaligned(), whereas the packed struc=
t
approach lowers inline to ldrb/strb and register shifts.

Regarding LLVM / Clang: it turns out Clang already optimizes this properly.
On '--target=3Darmv5te-linux-gnueabi -mno-unaligned-access', Clang successf=
ully
folds constant-size scalar __builtin_memcpy() calls into inline byte access=
es
with zero stack spills and no libcalls, so no bug was needed there. The
I/O regression appears to have been strictly an issue with GCC's lowering.

Thanks,
Ian

> Marc
>
> --
> Pengutronix e.K.                 | Marc Kleine-Budde          |
> Embedded Linux                   | https://www.pengutronix.de |
> Vertretung N=C3=BCrnberg              | Phone: +49-5121-206917-129 |
> Amtsgericht Hildesheim, HRA 2686 | Fax:   +49-5121-206917-9   |
