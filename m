Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.15.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796409513;
	b=fbkf27sbxcL2a5LlIGHzl33Q889W9UodHDAGOO332jdstDhVcbjMNXVu6sZM4PyK11SX
	 +SiYfDvAyo7zdenxYaqIWM65XbIBuj6GAVXL5IwLBL5YWlKwlGxip5NWIkfgYQ3Zct4jI
	 cuQxRiFEp4ewMPaz3RjsKbpEJFgzYbxdRhiGBL/s+xdbqQ7E0zsS3JXzf5LQCnbx4KWrQ
	 NjiI7qNrut8neU1cYpZoOBHJg/YGgZIC51NrUgZwPw1jyy3eNmrJGa6JLdsR0ba/Yy6xY
	 afHfUlNlk7a0DJdVwa2OHTkwXM9TnysjaBnmf62Z+cshaj29GM5SVyQFXYY/30MWOvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796409513;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:
	 UI-OutboundReport;
	bh=MaFCRHsNQ/hoc/9wcRvyhnNPpb/KSLO+VklGWQRweCs=;
	b=Oa95F9ucrJ1OIRpM3O31HWNid7U0DghKmqJ6KfBq2TotZCwBRZAYwqlSuAv1WyGkFqZD
	 lsT1czl832E0PDGiAPbljrAz/bb00saHnhZINZEkfKTMks9TG3L8jor637r9WisL5JfwI
	 zO9ZnwSFWho4fStTkCjiACVtIu1Hzl6xeQYDM1UCe5aDlDyIAG0arA2Q3/EG+lSLR++n3
	 XwhkPQHjC5+Fz6ZC0FVyXV7sfbzcEIjYS8MjgrOC+fM7GCPTKk9DNWl0WJQH8mvA7JJ3V
	 izXRf137T3Rs0NrUnmHAvU2qDYt/erFJoAhXjua1sahm1yn9c63OPpNQlh/jCzTEY7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmx.de;
	spf=pass smtp.mailfrom=gmx.de;
	dkim=pass header.d=gmx.de header.i=deller@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b="k/lGVFIA";
	arc=none smtp.remote-ip=212.227.15.19
Received: from mout.gmx.net (mout.gmx.net [212.227.15.19])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F257606A32C
	for <linux-parisc@vger.kernel.org>; Fri,  4 Dec 2026 18:38:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F257606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gmx.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmx.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmx.de header.i=deller@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=k/lGVFIA
DKIM2-Signature:  i=1; m=1; t=1796409510;
 mf=PGRlbGxlckBnbXguZGU+;
 rt=PGxpbnV4LXBhcmlzY0B2Z2VyLmtlcm5lbC5vcmc+;
 d=gmx.de;
 s=s31663417:rsa-sha256:Zhsp4Ea+vjJ5kmTr4ygsPPenKDZD
   i8StVmz/0L8xPU/LpD8J+yI1e+3myGeqkqHUXIJDvK7P6URZmH6WCVUvcrb1WCnJYnJ0vHg3xzm
   Of2cNl5DnDQYfXbDmJJt3FcoYx7EkXUKmJF62XFIsgqylEiNgYIrBqvLr1SEiAELMINo+OeJ5uF
   N2ApATWt/v2ZCrGJ3XDBlKNudlGsbiWxYt7hDORDCjfZUkk180RasvFiGS3JrOZ7iy2c6CGpglu
   rrg9+kQeKfIRY9gcyo3GDhsZQK1ZFgmzNWPeN6/4x1sa0sYXJfYbcRy1fMJfaL8CBC8313JVGuT
   eKYT1I8GNlzulw==;
Message-Instance:  m=1;
 h=sha256:
   w0xaA3B+SaLI0Ryl/VsH/B9JIwg3GcGK2K9vYTgA7Ww=:
   abtpgQ1HQS3eMZyN2Jo5gj65jnHq7Tz8HPMAvohy7fg=,
  sha512:
   ChDYhXwW83Os+0+chpnRmNV3FhpI2peIKu8DGiaiRrHUq5LwlGXDvGSaM6hkjrHVr29t2fQ79aBZh4r4CQFYxA==:
   r5VdzbykPVNNa3ICj8RJsqbdlEbhSnEjQIo4X+EW7NPyxD5gO0pvQHBVemo8b9rK7lBAEwwOuz2pvMm9GfWBjg==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.de;
	s=s31663417; t=1796409507; x=1797014307; i=deller@gmx.de;
	bh=MaFCRHsNQ/hoc/9wcRvyhnNPpb/KSLO+VklGWQRweCs=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:cc:content-transfer-encoding:
	 content-type:date:from:message-id:mime-version:reply-to:subject:
	 to;
	b=k/lGVFIApeqgcboHiZ6bAIfNGP8B+5UcG0VHwgeheKU63/rydhfcCiWS/p3WRHDo
	 eYRJNPjXASKsSVU3SfZkfOwnVwnPCS7/IKtqzuAxgeLF8VwVBWQ6xKsQckSjyr102
	 qy+kyE3SNXCsvJoj+YcM5PpTuYUc9ArhQ7ODiU1eTEXgwMy8jPwBEqC+p/9Mjuvkv
	 T9Fiv/vG7Gz2lgmyC5D7SHFHOBLv/i+MeWbZuMzhBv5OnOM04iYt/atxftd2q4Hki
	 R2X5UppvMzQj1I5Ox4DOrYC//L0olayvUdlu4SnYyB401YqGXpfDrttfSVTuEfq5K
	 JoHu9ecPWQbIUp/9ew==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx005
 [212.227.17.190]) with ESMTPSA (Nemesis) id 1MVN6j-1y0Kmq2S8N-00KR8q; Fri, 04
 Dec 2026 19:38:27 +0100
Message-ID: <a2052ae7-a88a-45ee-aba1-4b8c850a82dd@gmx.de>
Date: Fri, 4 Dec 2026 19:38:26 +0100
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
Subject: Re: [PATCH] parisc: align the boot wrapper's page-aligned BSS
To: Matt Turner <mattst88@gmail.com>,
 "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>
Cc: linux-parisc@vger.kernel.org
References: <20261126-parisc-boot-bss-align-v1-1-c4457377ee33@gmail.com>
Content-Language: en-US
From: Helge Deller <deller@gmx.de>
Autocrypt: addr=deller@gmx.de; keydata=
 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
In-Reply-To: <20261126-parisc-boot-bss-align-v1-1-c4457377ee33@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:a0xOY5XljxaC2kh599FDAk+Z/O4kfUsizBGLZYtkOxhfrh/h+MB
 KiS/VjFChsuK8fmhowPaunKNTwt6+J4lZonI0AHRhrm0pJQcJ1gwfB1M4aytcfbYN/xEoip
 WUe8kGtBij+VgnO4SI2LxKBUO/f2vLmV5JjxeQA54bMs9xzE4wZGiVqWmN9nlay68Q9bTha
 P6duo904FpfFtHC/gvVLg==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:Q7Pgv8LJ9Qw=;A2QaVvdn+AYKnAZ2kHs9Mvjg4Y5
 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
 AYnxoV3BMi38=

On 11/27/26 03:51, Matt Turner wrote:
> real2.S puts real_stack, the stack the boot wrapper uses for firmware
> calls, in __PAGE_ALIGNED_BSS. In assembly that is only a .section
> directive, and aligning the section is the linker script's job, which
> the main kernel's BSS_SECTION() does. The boot wrapper's linker script
> has no rule for .bss..page_aligned, so the catch-all *(.bss.*) sweeps
> it up wherever the preceding input section happened to end.
>=20
> In a gcc build of the boot wrapper for a C8000, real_stack lands at
> 0x1506168, which is aligned to 8 bytes rather than to a page. Where
> it lands depends on the sizes of everything placed before it. An
> experimental clang build put it at an address that was not even
> doubleword aligned, and real64_call()'s first store to it took an
> unaligned data reference trap before the kernel had been decompressed.
>=20
> Align the section and name it explicitly, ahead of the catch-all.
>=20
> Signed-off-by: Matt Turner <mattst88@gmail.com>
> ---
>   arch/parisc/boot/compressed/vmlinux.lds.S | 3 +++
>   1 file changed, 3 insertions(+)
>=20
> diff --git a/arch/parisc/boot/compressed/vmlinux.lds.S b/arch/parisc/boo=
t/compressed/vmlinux.lds.S
> index 87d24cc824b6..15a7d8534abf 100644
> --- a/arch/parisc/boot/compressed/vmlinux.lds.S
> +++ b/arch/parisc/boot/compressed/vmlinux.lds.S
> @@ -76,6 +76,9 @@ SECTIONS
>   	. =3D ALIGN(8);
>   	.bss : {
>   		_bss =3D . ;
> +		/* __PAGE_ALIGNED_BSS is only a .section directive in assembly. */
> +		. =3D ALIGN(PAGE_SIZE);
> +		*(.bss..page_aligned)
>   		*(.bss)
>   		*(.bss.*)
>   		*(COMMON)
applied.

Thanks!
Helge
