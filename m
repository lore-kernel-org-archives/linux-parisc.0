Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.15.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796452279;
	b=iOdHYeF93IB044qWP0lrxT0C9IO3KOL2EshBKv1TTiZGeRd9xWciQ3PpeWGYeitHZhGZ
	 lp8TT9Q/0Ax0bRgn+NDRUTZQLNFgFxw6csZ95Jl+JkQ9svtzfSnzaOuORWYXzRbPlTzOI
	 0++huWFqrBAqD0smi12SDh685dZadBIAcguxypWUMfo01rFnQs+STTfLcwP4Ev5R0e/Vy
	 9EjtUvyYcTzJ5UVmDOrEWGlR9Vtx4hbtqgNdPITwXM/gLWgFKadAZpGh77aflXB+10+An
	 A6gVmzhvSg7YdxnyBYnE6ghgddnKJ+1aXrnjnBh5yeHHw6FXfYEkaBa9C6hfS/o6ZQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796452279;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:
	 UI-OutboundReport;
	bh=W5qTL3fQPDaXbqE4IzTkM3+xjMMho3FOQUnMtgnqisI=;
	b=VY1C8oNKZf+/Ofm6aJYkDAi5guuG6H37gGVTAG7+XHkm+qedwOL04KBrkDHVO0Sn4JwJ
	 odG67yXK4Znsxv0x68oetgm9PG1iicOPx1RlqVRY3LDKZEI88od85fCfOKKsblar0rDrE
	 xqeuQrkKgMN/8MX0fQLwcE+4zBK3astxJf0XkRz92nls748lJlzqcDq/36yMvYeV2zfz+
	 gunEKYrptoAeBJLS3Kea1ghGHbgGbA4/dl5irwFiEJRDfcWTziBmUgsODYBRGf96EBDyy
	 TMDJD8q4VEwrED94a6nylu8yuKyrM3Mr1UZXiJF1GE2ft4GxLGSZdIJSTkB9qCFAcvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmx.de;
	spf=pass smtp.mailfrom=gmx.de;
	dkim=pass header.d=gmx.de header.i=deller@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=ZMg8rVBI;
	arc=none smtp.remote-ip=212.227.15.19
Received: from mout.gmx.net (mout.gmx.net [212.227.15.19])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 562C8606A322
	for <linux-parisc@vger.kernel.org>; Sat,  5 Dec 2026 06:31:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 562C8606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gmx.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmx.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmx.de header.i=deller@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=ZMg8rVBI
DKIM2-Signature:  i=1; m=1; t=1796452276;
 mf=PGRlbGxlckBnbXguZGU+;
 rt=PGxpbnV4LXBhcmlzY0B2Z2VyLmtlcm5lbC5vcmc+;
 d=gmx.de;
 s=s31663417:rsa-sha256:SoO9pMzrub5g9H2/YNd5H9gAp0T+
   amgkSvb6v5TX2Xs5mtoca1DwiizH5FWdIe7vhgMXU56PobG8dnBaa/Ic4YvxelcyE/Wxrweu1Tt
   YM4+m4/re77dXmwCStUUEiJuqxz3CurUXXsI6dPwRpUGSXoHV13iuqynKhM1UTQTKVift21TbKd
   IQrfVvCx7wNPFwvGiNE9d07DL3tkdbQKaAnM1G/q/8gM59DElGNb4i3AoiG0dMRNm6vabnDEX36
   qahbpI1DRrZ6VtYVzM8dr13o54LkTuWcQ0LZh+GYJBHLN+CcqcsVUxzDdx9GmgvbDOPIVFAcJHF
   TzlL1x2STZgRKQ==;
Message-Instance:  m=1;
 h=sha256:
   K4OxYDml3jxbBUBup8CSFuHGlhRDemhuXF2fb8KexF8=:
   lt3nqw+k8EqqhQnB4l2MEOc//5ebXCVDiFGRYWpClEA=,
  sha512:
   YO7um7xhCLEOsJcvqzGglGKm1Y4RGKRp/BnptwmxZurYqpt9zhU+cjcJtEzuHBius9BP86Mgu8R4vu71CHcW2w==:
   CLVaJVE965QfMOwMK18hlltqrUgEbSD1wdU2sOWwVJ3bRfZkmVSjx+GuxXY7VOrVGSAdfabR648M7HdbLLqJmg==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.de;
	s=s31663417; t=1796452272; x=1797057072; i=deller@gmx.de;
	bh=W5qTL3fQPDaXbqE4IzTkM3+xjMMho3FOQUnMtgnqisI=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:cc:content-transfer-encoding:
	 content-type:date:from:message-id:mime-version:reply-to:subject:
	 to;
	b=ZMg8rVBIAorx5c6cr+eVyjkoBQYrTWhL73s0JhuljoOGepyZnsBYRRkQMFBDKbJn
	 grdInCanCi4B7bBmfL13a5E0Tr35KN7ditNhu6YQzlgfuhR36VeBGPWTVvb9kXoeu
	 /HRp8qEs78skgDdPxNsSPbOW1Oh/mPU2FAs0OLQ6HZ8ULHjFVq1YbXQMHV2efOUe2
	 9k9KsawBt/rwaoE5lX01pafh+c2afT6SZAvCofWqIHZJ9r/WVYB8jXc6vbdecEOZb
	 ggqiKSkPe1RGWLdBSwBQngeEEhWhfB7Cq0skHSC/O/vVI0pqsp9z1JWPwRFi5JqF4
	 mqRJl3rWS5oYRirB4w==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx005
 [212.227.17.190]) with ESMTPSA (Nemesis) id 1N63Vi-1yX1ya2kki-00wmDe; Sat, 05
 Dec 2026 07:31:12 +0100
Message-ID: <7a8c1a97-155a-47d9-856b-9540345ef863@gmx.de>
Date: Sat, 5 Dec 2026 07:31:11 +0100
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
Subject: Re: [SPAM] [PATCH] parisc: Mark cr16 clocksource unstable on SMP
 again
To: Matt Turner <mattst88@gmail.com>, John David Anglin <dave.anglin@bell.net>
Cc: linux-parisc@vger.kernel.org
References: <20261126-parisc-cr16-smp-v1-1-fb8e1f730eca@gmail.com>
 <a57a5e11-8783-4c48-8473-1ad93063c6f8@bell.net>
 <352933bd-45f2-4201-8643-dab000f70e66@bell.net>
 <089383d0-c045-49e6-a880-7f7af15b9cd7@bell.net>
 <fe273cb9-43c8-4f3e-adf8-dc075f56b40e@gmx.de>
 <0977d4b3-5a84-418a-8e85-fd12f10c42dd@bell.net>
 <CAEdQ38HzucmB9_4D7+8Pc0Zh=VjQpKtfZKnyKc68MV8CMrQeRQ@mail.gmail.com>
From: Helge Deller <deller@gmx.de>
Content-Language: en-US
Autocrypt: addr=deller@gmx.de; keydata=
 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
In-Reply-To: <CAEdQ38HzucmB9_4D7+8Pc0Zh=VjQpKtfZKnyKc68MV8CMrQeRQ@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:d0kHSbn4IGzw4gz5ZvOv90sHARyjg9xszOa8RM0ypgfL3N3lqMw
 GvFkV7qzmaiqs76RBo6mCcNDMdatmgTj1RJnPAyGtwa56SqHgbxhkRgKdDVAidyLwnUKEtX
 eEWUjUXjCLi6emmFXysA6xddNbY+7ygQaCjysWSK+B51nqX/OunIMv2t+sFTHoketbvoYbD
 nK/bcu2XIcjcdHmduZr1Q==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:Pea8N4XgRDU=;NsELho2La0lrja/Ru3E1WX5o9SL
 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
 O9bJET9ITtFM7yAvYpqqGpslGC1aSBtYM

On 12/5/26 05:12, Matt Turner wrote:
> Oops, pressed send too soon. Here's the rest of the reply.
>=20
> On Fri, Dec 4, 2026 at 3:22=E2=80=AFPM John David Anglin <dave.anglin@be=
ll.net> wrote:
>>> Maybe it's also a possibility to check how C8000 firmware synchronizes=
 the cr16 clocks
>>> at startup and implement something similar in the kernel?
>>
>> As I understand it, each CPU has a cr16 counter and all counters run fr=
om a common oscillator on
>> workstations and small servers.  Maybe on large servers, there is more =
than one oscillator.  At
>> startup, the OS reads the TOD clock and initializes cr16 on each CPU.
>=20
> As far as I can tell, firmware doesn't synchronize them, and the OS
> can't set them either: mtctl to cr16 writes the interval timer
> comparator, not the counter.=20

I believe HP-UX does something to syncronize the CPUs (but not via mtctl t=
o cr16).

> So v2 leaves the counters alone and keeps
> a per-CPU offset that the clocksource adds, measured with a ping-pong
> between CPUs at boot, when a CPU comes online, and every 60 seconds.
>=20
>> Without ntp, etc, I don't know why the cr16 counters would diverge afte=
r they are initialized.
>> Maybe we should just use one counter?
>=20
> They don't diverge here: they start at different values and then run
> at the same rate. Over 100 minutes the measured offsets moved by less
> than 20 cycles. On my C8000 (two PA-8900s) the cores start 0.5 and 0.8
> seconds apart within each processor and up to 2.4 seconds apart across
> processors, so a task that migrates can see time go backwards by
> seconds.
>=20
> A single counter would need an IPI for every clock read, since a CPU
> can only read its own cr16.
>=20
>> I've never seen a problem with this on mx3210 (rp3440) or atlas (c8000)=
.
>=20
> That surprises me, given the offsets above. v2 prints each CPU's offset
> at boot, e.g.
>=20
>    cr16: CPU2 offset -2646389596 cycles (reference CPU1, round trip 852 =
cycles)
>=20
> If you get a chance to boot it on atlas, I'd like to know whether it
> shows offsets like these or whether my machine is the odd one.

on my C8000:
[    6.862143] cr16: CPU0 offset -127 cycles (reference CPU2, round trip 7=
93 cycles)
[    6.961096] cr16: CPU1 offset -124 cycles (reference CPU2, round trip 7=
99 cycles)
[    7.061109] cr16: CPU3 offset -125 cycles (reference CPU2, round trip 7=
98 cycles)
[    7.157043] clocksource: cr16: mask: 0xffffffffffffffff max_cycles: 0x1=
cd42e4dffb, max_idle_ns: 881590591483 ns

Helge
