Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.15.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796412189;
	b=GsqANQU0qJiT2g9k7HzHzwawd38o0/6GFCLHg3mNK7ijRXd26qXk5weo+QcQnvOTlftQ
	 z96xVXGMx6ESLk4maO0gumfaV8WOg4fUUCIYFmUmLnW2jv2S0Qra81tPT9wOZT+0Hm9ez
	 QZgp8xZCrKWMSWp8whw8ZXa10/c5wBbuwRBigS37oFlHFv80NuIK4mBMv7Jsw6o8WLPEq
	 hO4342yI7qHd+GK3l9rJQ60dNEKAgbzX1qu91/HyHkW6ozal02tfdGLxFv0GDsbP5ynbw
	 ONvlfnscSSzvdXFUayCLTuRxP1hrfsTsICKqq1CUJiEHa3cfco1nXP0ZjpbTs7Ew9eQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796412189;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:References:Content-Language:From:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:
	 UI-OutboundReport;
	bh=S6rXHyIWeUm9KuXR7DdOIlZJRb69GxHpznF0lowZwBw=;
	b=ppCPHSuwVn3sGdsMBjxPujiy28oxAcErmVRy4LK5XtGnmvcXqfMOZBPPApurpeT+bbc8
	 t0fwK/pSYyMU3SLBglgH4Bq1k1vR9vWIO2k6Waw4LzsjGqpXtciknBhHlXt3P6k6ZZgMv
	 ApKOsJEA4h9JYCpZRDw6+/tG/AvnHVzhJl0HcCUQrP6abtpxKnuRrfDULOANu07FEzGWj
	 JdXXbihdz7Yf8H9zIj1O0IWmrZH63KRaWjIYUwYKkMzshPxdORn8ZZpMaLblSpncNgaFt
	 Atatyvw07mFw1C1Q1rm0qc6ZtVpXuPhA9qRxHJ1oqylOZyjxJ3y+ZwEl5SCSFF4znGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmx.de;
	spf=pass smtp.mailfrom=gmx.de;
	dkim=pass header.d=gmx.de header.i=deller@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=pLPkUmdc;
	arc=none smtp.remote-ip=212.227.15.15
Received: from mout.gmx.net (mout.gmx.net [212.227.15.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BED29606A322
	for <linux-parisc@vger.kernel.org>; Fri,  4 Dec 2026 19:23:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BED29606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gmx.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmx.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmx.de header.i=deller@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=pLPkUmdc
DKIM2-Signature:  i=1; m=1; t=1796412186;
 mf=PGRlbGxlckBnbXguZGU+;
 rt=PGxpbnV4LXBhcmlzY0B2Z2VyLmtlcm5lbC5vcmc+;
 d=gmx.de;
 s=s31663417:rsa-sha256:W+2NoM0UI1JCNOHIKHrFVrsNS/Vn
   Su3dZYFGu2u4EpFT6I8ofhvI3juPVe1b95Yjd2iUMNZQtvGMOT7q6VvVYrJiYY012w62fgJR4QO
   Vg+ujTAOTnTUA4nzl6O9uxZcJ7hvR6pABpFVsMBTOTYDqKCB26LqYf7bPbz8BI5XlK0VzNDl2kF
   wXS5FceMC7+TPrvZCfGkJ/0tSsgY7jsegk3kf+DfZDsgUb0zovtJyFTi7KLyrmoKXfN6kfIpeWQ
   6TX2gWU+MyOhFtYYlKbCmxf7P1I8tuOg5F4rZhxGaF3FmKHZy1LmlPivQDNHH3tCYKOKQGhCRcd
   7ojw7nE9n7MSOg==;
Message-Instance:  m=1;
 h=sha256:
   Hv1PxRBpWAAPAMBEbtp9dx35HkiFm0Qg9+OrUWhwHG0=:
   9370FEpqtW3V5URxFjM3l48hW9bVcyr1Zlz7d9M6A0k=,
  sha512:
   iPAdrm7mQX5Eo2KbWImVAbl0id042KT2oxloK96OkdvJlft7fmLlbAxgOd67FuVz0mgtiHzs801DKUqhzBnZeg==:
   HIn1KSRupRHxtuZ7xC/53mDW160G/ZSKQmIi2sxW6iswuV+OgS18WRC2gxjw1fmRtx5JQjoUSE8re+A6DG661A==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.de;
	s=s31663417; t=1796412184; x=1797016984; i=deller@gmx.de;
	bh=S6rXHyIWeUm9KuXR7DdOIlZJRb69GxHpznF0lowZwBw=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:
	 References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:cc:content-transfer-encoding:
	 content-type:date:from:message-id:mime-version:reply-to:subject:
	 to;
	b=pLPkUmdcqHvOUTiNoH5lbywWR5fiN6PwUE68XD/wbVMTUssjQDpxBTYHAwzVFooV
	 eQ8pf/WjFk7mEC1n9Fr3trd4tfowrcUo1I2e/TyAnCxxDnxNj3tF6XoIQo22/O4pV
	 ilu1r+vl8QIvtNmc8mLswWqbBcHfooC3k9DJzpQx15kjNoXL5ajvjkPyrQ2sFiQZg
	 jGnMcIj48LWhmgNeYEw/SCzEmrFoAtCY+Ggzx7DIg69Zl4SbilTDefYBaLBexWiNE
	 ALyMJ6LAKrzaxwJCJAP/92EX6m7BuIhZuKVy7SkPvOVMSD0clgmk5/X3g2/APfWXI
	 jgGvRtgFi9rTnbOqFw==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx005
 [212.227.17.190]) with ESMTPSA (Nemesis) id 1MJE2D-1xsbr90jdb-00SB1R; Fri, 04
 Dec 2026 20:23:04 +0100
Message-ID: <fe273cb9-43c8-4f3e-adf8-dc075f56b40e@gmx.de>
Date: Fri, 4 Dec 2026 20:23:02 +0100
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
To: John David Anglin <dave.anglin@bell.net>, linux-parisc@vger.kernel.org,
 Matt Turner <mattst88@gmail.com>
References: <20261126-parisc-cr16-smp-v1-1-fb8e1f730eca@gmail.com>
 <a57a5e11-8783-4c48-8473-1ad93063c6f8@bell.net>
 <352933bd-45f2-4201-8643-dab000f70e66@bell.net>
 <089383d0-c045-49e6-a880-7f7af15b9cd7@bell.net>
Content-Language: en-US
From: Helge Deller <deller@gmx.de>
Autocrypt: addr=deller@gmx.de; keydata=
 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
In-Reply-To: <089383d0-c045-49e6-a880-7f7af15b9cd7@bell.net>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:wFM2nIC33jVlkB7VL9d1fr7uV+8/vpyweed2nTiyIvQDaCE6t4P
 6VxNghgCH4ta/4YsmwwPSHPtEqkGGK2jXlGHhfnymHWGM9qoD4Gl6vm2c4GSZq0JPKd8fYf
 39VpyBf02Lu67Y/HvIEOXuaPtla7CV7MoZ+FKLAQ4hhhjeqfKyz+KDwHL8V5LupowzZStVI
 NyjLhUYfa6YzkhP2aF32A==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:d9JbQJb6Dx0=;M3nosTed9TjtrUMs/cl9V7uVN2Y
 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
 UAQPOH8/39kMFTKeEDLGe480e3BRRRdWU

On 11/30/26 04:36, John David Anglin wrote:
> Hi,
>=20
> One more data point on this rp3440 (4-core 800 MHz PA-8800): I measured =
the actual cross-CPU cr16
> offset by pinning a loop across CPU 0 -> CPU N -> CPU 0 and taking the m=
inimum round-trip sample:
> CPU 1 vs CPU 0: offset =3D +799 ticks (+998.8 ns), min RTT =3D 150558 ti=
cks (188.2 us)
> CPU 2 vs CPU 0: offset =3D -1055 ticks (-1318.8 ns), min RTT =3D 139018 =
ticks (173.8 us)
> CPU 3 vs CPU 0: offset =3D -497 ticks (-621.2 ns), min RTT =3D 150542 ti=
cks (188.2 us)
>=20
> So on this SMP system, the cr16 counters across all four cores are align=
ed within ~1.3 microseconds
> (down in the cross-core migration asymmetry noise), and the oscillator d=
rift is only -4.626 ppm.
> Downgrading cr16 to rating =3D 0 and CLOCK_SOURCE_UNSTABLE on SMP system=
s without a secondary 64-bit
> platform counter throws away a 1.25 ns resolution clocksource that is sy=
nchronized to ~1 us across
> cores, forcing a fallback to jiffies and breaking ntpd (which also keeps=
 the PDC TOD clock updated
> via 11-minute sync).
>=20
> Thus, if you don't have a local high-resolution clock source, it's prett=
y much a requirement to run
> ntp or chrony to maintain clock synchronization.

So, how should we proceed with the patch? Apply it for stable?

I think no existing physical machine has any other high-res clocksource be=
side
the cr16 counters (although PAT firmware mentions the possibility to provi=
de such clock).

Having ntp running is not a problem IMHO, as long as we don't get "time ru=
ns backwards"
warnings, as can be seen on the debian buildd servers.

Maybe it's also a possibility to check how C8000 firmware synchronizes the=
 cr16 clocks
at startup and implement something similar in the kernel?

Helge

 =20
> Dave
>=20
> On 2026-11-29 9:17 p.m., John David Anglin wrote:
>> Hi,
>> Following up on my previous message: on my rp3440 (SMP), cr16 is the on=
ly hardware
>> clocksource available (there is no 64-bit platform counter):
>> $ cat /sys/devices/system/clocksource/clocksource0/available_clocksourc=
e
>> cr16
>>
>> Marking clocksource_cr16 with CLOCK_SOURCE_UNSTABLE and rating =3D 0 on=
 SMP forces
>> the kernel to fall back to jiffies, which is too coarse for ntpd to dis=
cipline the
>> clock (producing the ~320-750 ms offsets and ~400 ms jitter above).  Af=
ter reverting
>> this patch so cr16 remains the active clocksource, ntpd syncs cleanly w=
ith
>> sub-millisecond offset and jitter:
>>
>> dave@mx3210:~/gnu/gcc/gcc$ ntpq
>> ntpq> peers
>>       remote           refid      st t when poll reach   delay   offset=
   jitter
>> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D
>> +time13.nrc.ca   132.246.11.233   2 u   45   64  377  18.1744   0.1666 =
  0.3055
>> -s-216-232-132-1 216.232.132.102  2 u   52   64  377  59.3704   1.3913 =
  0.3310
>> *ntp1.yul.canix. .PTP.            1 u   52   64  377   5.2611  -0.2417 =
  0.3823
>> -s-216-232-132-1 .PPS.            1 u   52   64  377  59.9847   1.4720 =
  0.8548
>> +mctnnbsa45w-142 .PPS.            1 u   50   64  377  23.3632  -0.5432 =
  0.6421
>>
>> Perhaps cr16 should only be marked unstable/downgraded on SMP if anothe=
r higher-resolution
>> clocksource is actually registered, rather than falling back to jiffies=
.
>>
>> Dave
>>
>> On 2026-11-29 8:44 p.m., John David Anglin wrote:
>>> Hi,
>>>
>>> Did you check whether ntp syncs with this change?
>>>
>>> dave@mx3210:~/gnu/gcc/gcc$ ntpq
>>> ntpq> peers
>>>       remote           refid      st t when poll reach   delay   offse=
t   jitter
>>> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D
>>>   time.nrc.ca     132.246.11.233   2 u   10   64    1  16.9890 322.884=
1 415.8595
>>>   time.cloudflare 10.70.8.36       3 u   10   64    1   3.9136 323.003=
7 422.1554
>>>   time.cloudflare 10.70.8.36       3 u    9   64    1   3.9537 750.556=
9 411.6891
>>>   ntp2.torix.ca   .PTP0.           1 u    8   64    1  23.8445 748.784=
4 294.9728
>>>   zero.gotroot.ca 38.39.162.140    2 u    7   64    1  58.8008 758.631=
3 266.1229
>>> ntpq> quit
>>>
>>> Dave
>>>
>>> On 2026-11-26 9:38 p.m., Matt Turner wrote:
>>>> Commit 340233dcc016 ("parisc: Mark cr16 clock unstable on all SMP
>>>> machines") stopped the kernel from using cr16 as its clocksource on S=
MP,
>>>> because the cr16 interval timers of different CPUs are not synchroniz=
ed.
>>>> Commit b5ff52be8913 ("parisc: Convert to generic clockevents") moved =
the
>>>> clocksource registration into time_init() and dropped that check, so
>>>> SMP machines use cr16 for timekeeping again.
>>>>
>>>> On a C8000 with two PA-8900s, the cr16 timers of all four CPUs differ=
,
>>>> by 0.5 seconds between the cores of one processor and by almost 3
>>>> seconds across processors. With cr16 as the clocksource, time jumps
>>>> backwards whenever a task moves to another CPU, and systemd-journald
>>>> keeps rotating its journal with "Time jumped backwards".
>>>>
>>>> Register the clocksource from a device_initcall() again, once the
>>>> secondary CPUs are online, and mark it unstable on SMP as before.
>>>>
>>>> Fixes: b5ff52be8913 ("parisc: Convert to generic clockevents")
>>>> Cc: stable@vger.kernel.org # v6.12+
>>>> Signed-off-by: Matt Turner <mattst88@gmail.com>
>>>> ---
>>>>   arch/parisc/kernel/time.c | 22 +++++++++++++++++++---
>>>>   1 file changed, 19 insertions(+), 3 deletions(-)
>>>>
>>>> diff --git a/arch/parisc/kernel/time.c b/arch/parisc/kernel/time.c
>>>> index 71c9d5426995..c14fb9002cdd 100644
>>>> --- a/arch/parisc/kernel/time.c
>>>> +++ b/arch/parisc/kernel/time.c
>>>> @@ -229,7 +229,23 @@ void __init time_init(void)
>>>>  =20
>>>>   	/* check for free-running 64-bit platform counter */
>>>>   	parisc_find_64bit_counter();
>>>> -
>>>> -	/* register at clocksource framework */
>>>> -	clocksource_register_hz(&clocksource_cr16, cr16_clock_freq);
>>>>   }
>>>> +
>>>> +/*
>>>> + * Registered once the secondary CPUs are up: time_init() runs befor=
e that,
>>>> + * when num_online_cpus() is still 1.
>>>> + */
>>>> +static int __init init_cr16_clocksource(void)
>>>> +{
>>>> +	/* The cr16 interval timers are not synchronized across CPUs. */
>>>> +	if (num_online_cpus() > 1 && !running_on_qemu) {
>>>> +		clocksource_cr16.name =3D "cr16_unstable";
>>>> +		clocksource_cr16.flags =3D CLOCK_SOURCE_UNSTABLE;
>>>> +		clocksource_cr16.rating =3D 0;
>>>> +	}
>>>> +
>>>> +	clocksource_register_hz(&clocksource_cr16, cr16_clock_freq);
>>>> +
>>>> +	return 0;
>>>> +}
>>>> +device_initcall(init_cr16_clocksource);
>>>>
>>>> ---
>>>> base-commit: 9437ee8b6cf607e883b36e44bd755968daaebd48
>>>> change-id: 20261126-parisc-cr16-smp-c6327c4c178e
>>>>
>>>> Best regards,
>>>> --
>>>> Matt Turner <mattst88@gmail.com>
>>>
>>>
>>
>>
>=20
>=20

