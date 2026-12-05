Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.15.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796449648;
	b=WT+hkonWzZDJuymphFvT451A0WjHl7q5IrAUef4TmPgo6eOx/4zFsCRFhoJ889mpoMGP
	 Vq27uErmtyh9caDSlUBj55FAtJ8X3RyMblPSiPdeSVewXGYv+jB9p+7DXJ5BaKlkVPh34
	 /fJ01qmOaU8TBdm6U1c3GxDkyJ/zQ43nZEGWh9yCof/+iKWBFUhkEcBzV5Nkve64wy9dJ
	 lAHqcMoxJIvkA/nEs21JZ1nd1QJSi/x4jZEw1p/ECTHHphpHtJXIdXiMAJEpHP7vQJmiE
	 HGcCABU2zmBk9ZsKhVdO4zS1MGE9XJRPCTX8femG0Gu1W+QsjW35im98++mn1TomkSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796449648;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:
	 UI-OutboundReport;
	bh=P0GqXtQuzuWaKxpvQOcNbIV/LGfCUk8TZGnvZHrvc+I=;
	b=QvvgFjCmRzsT0Lo8mJiLsUa0Jh9QA0EFN7R74WYtcUSIpIK0c446jIb79B7HHHEM9tlu
	 PNDG2/K8LvuewYpjc/MCMy0SyH+x8VHBYyos0MK5cdabNcngk1Fc9KgK+EVdS7RP0HOnf
	 aWH22mBhcrMxSqMslwhTso5wZqNiy9CnzNwl1dTyrciv70DDRv6brn7wSANQYNo4BieqF
	 2tU2N8P0SbLmCLEuB9AjL/ngU2TN2+/0uYbuPhLWFoi8iIxu0ipCEZ7hGkuebyDUlLPaY
	 Dq95ginkcDFCNR6PbsWiXq9w8x/spsDzabZQtSfk97YhBbVoLHfHCDf1mnsliR1VMug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmx.de;
	spf=pass smtp.mailfrom=gmx.de;
	dkim=pass header.d=gmx.de header.i=deller@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=PCleZx2k;
	arc=none smtp.remote-ip=212.227.15.15
Received: from mout.gmx.net (mout.gmx.net [212.227.15.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDEFB606A322
	for <linux-parisc@vger.kernel.org>; Sat,  5 Dec 2026 05:47:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BDEFB606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gmx.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmx.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmx.de header.i=deller@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=PCleZx2k
DKIM2-Signature:  i=1; m=1; t=1796449644;
 mf=PGRlbGxlckBnbXguZGU+;
 rt=PGxpbnV4LXBhcmlzY0B2Z2VyLmtlcm5lbC5vcmc+;
 d=gmx.de;
 s=s31663417:rsa-sha256:YGTz9Jh8u3quPxKI8WqJYgrz+NIx
   6AAIP5TTwyfSQKbteTDH7BbXnKtgHKboPkHQytHw6EO7rXxLLax9JQLUy5HDZi+yfePGqNA3n1i
   sBzytULY/ovkpkl52x4h4nuNX7I8fZO8FyjdDvyHflmjsMQ/oq6yQeQUgCTUpUYHH7OODRvatZB
   1B4M90y0J2fXap6Gyqr/921DWcFae90y/2pcYQN3NhYQGh0DTpX+Hk86NYcewKMAP2/eEN6ijxZ
   esjNDLJEKfp/yB35lYhCvng8Z+Qc4JkYNUt6s3nztnJXk0bau3a0Jm91mbG4UB7TB8joCc26xDQ
   Go7YRIzn+ksGXA==;
Message-Instance:  m=1;
 h=sha256:
   P9VwQUjYa5IwnZf+3N/dBnQFNLgkmcmwbZbodQ+1gTQ=:
   dHnpy7IswWIVVM1s5Yk6l85dd+hcvjuUDl566+WpV2Q=,
  sha512:
   J8wmIaYsHE1NVr6vxzud26K8oYKXEc1o5GQ9sV6n94nAFKpJ5Tw5gw15xZgicmBosc3TZoJ/HtDnNHxoP+M1iw==:
   zZ5SFutUQPpdJHh4IYcsnY/ukPFQRF9PIB25llq2ANPb7Klg9lq+8ZklIVK7+nxeUboGaalEv5mHUrFLcud8ww==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.de;
	s=s31663417; t=1796449638; x=1797054438; i=deller@gmx.de;
	bh=P0GqXtQuzuWaKxpvQOcNbIV/LGfCUk8TZGnvZHrvc+I=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:cc:content-transfer-encoding:
	 content-type:date:from:message-id:mime-version:reply-to:subject:
	 to;
	b=PCleZx2k+SrePSnD26I8qR0KYpVQlq8lb/UeJPeop3o0hySWVcnOzcM/8ZBpCNhJ
	 fH2RvbLV0/h7VPAFMTUBPTUWg+pJAHS0GMwpf4xxzFZm6tqfeDbjZolwykUQVNTsk
	 DLmNtXOzBYXK4zRAZkwBxb1aluaNtnYf8eiIj8jLo2GO63QlZ9PPHpyYNxGOoZx/2
	 iTiPrwdB4U/yy1uk6+Evrk8IQFmvb21fdb31jdbXLG+JQCS1qZ9/RRZpvCaRULgee
	 1b3CGNkDKEXlwqDW3lQ6a3JQwv3z3Li+CRWQYSKauy9PiknKYm2zX53RUVBhmfCws
	 P3V+DxH7n5u+HDgZow==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx004
 [212.227.17.190]) with ESMTPSA (Nemesis) id 1MbzyP-1yBG9p1wqN-00izmW; Sat, 05
 Dec 2026 06:47:18 +0100
Message-ID: <12760a3e-52ea-4b1a-a4fd-51926a21c26f@gmx.de>
Date: Sat, 5 Dec 2026 06:47:16 +0100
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
Subject: Re: [PATCH 0/5] parisc: Fix lockdep warnings and hangs under
 CONFIG_PROVE_LOCKING
To: Matt Turner <mattst88@gmail.com>,
 "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>
Cc: linux-parisc@vger.kernel.org, John David Anglin <dave.anglin@bell.net>
References: <20261204-parisc-lockdep-fixes-v1-0-6b0cdd3ead82@gmail.com>
From: Helge Deller <deller@gmx.de>
Content-Language: en-US
Autocrypt: addr=deller@gmx.de; keydata=
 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
In-Reply-To: <20261204-parisc-lockdep-fixes-v1-0-6b0cdd3ead82@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:FRC+Ctl5QOxV+T2Mo0cWblkD53CEUaDZWuBRc2tPoEIyc15pGzT
 Gzuek1PA4Otg/yodwstIu1pFUwjyQnWUEufrAgK0k3voguohz86BKTKTeizHGwyVmeAfzND
 yOkNBBxE4yCtqfp50ucXDpgkxVVo2kkLRvGX7M6zJXbeXMmrugftWi/ui7sLOI8VKYSCL6L
 c99S62lVXeyryABnkblLg==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:Jbyauy1Si60=;YQcwpsEaSsrk7fEObjr7QrQpV6U
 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

On 12/5/26 04:42, Matt Turner wrote:
> Running a lockdep kernel (PROVE_LOCKING, DEBUG_PREEMPT) on a C8000
> turned up five bugs. The unwinder one hung the machine: a trace that
> started from an interruption from user space looped forever. The
> machine also hung after CPU hotplug, which sleeps with pdc_lock held,
> turned lockdep off.
>=20
> Tested with lockdep on a C8000 (2x PA-8900), on top of my cr16 and
> HPMC series: boot, and 27 CPU offline/online cycles over 5 minutes with
> no lockdep or preemption warnings. Build-tested on 32-bit.
>=20
> Patch 1 needs a739c9192173 ("parisc: irq: Trace hardirq state in
> do_cpu_irq_mask()"), which is in v7.4-rc4.
>=20
> The 8 second mdelay() in patch 5 is not pretty. It keeps the existing
> rule that no PDC call may run while a CPU goes into rendezvous.
>=20
> ---
> Matt Turner (5):
>        parisc: Let RCU watch interrupts taken from idle
>        parisc: unwind: Stop at interruptions from user space
>        parisc: Use inc_irq_stat() for the FP assist and unaligned counte=
rs
>        parisc: Don't enable interrupts in ipi_interrupt()
>        parisc: Don't sleep with pdc_lock held when taking down a CPU
>=20
>   arch/parisc/kernel/irq.c       |  4 ++--
>   arch/parisc/kernel/smp.c       | 11 ++---------
>   arch/parisc/kernel/traps.c     |  2 +-
>   arch/parisc/kernel/unaligned.c |  2 +-
>   arch/parisc/kernel/unwind.c    | 17 +++++++++++++++++
>   5 files changed, 23 insertions(+), 13 deletions(-)
series applied.

Thanks!
Helge
