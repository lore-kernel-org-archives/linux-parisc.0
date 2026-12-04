Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.71.208.29
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796415739;
	b=cLCedCul2R27xQmX938vTLRIF0VmPL79AW/tn/maKYWaHtLfrqzF6BSuyCCmPHcMQCCO
	 RWM6JBXvnKvF8KpHb7Xam8aRkFdGBWbKwx1u8b5AGJAm2xbU8SRCzErwolsMHORmoFwnG
	 wgkOM/GpMvyow+J8kVg8xdKKozSBqYMqo/x3lT/MrJqPNjjFG+EpcHNjLtZnJJfNAKe1Q
	 Ol1zCG9PfRzyEWZyqhHr1Yvdil9D/USi7z8TV9pqcCBzYBqM3PEjtuIn6jAfcpK9fZxAD
	 xY5MJlEpFTOhEsybzrAtnQdJ2pUfm1niF6xpdduuE+zJeH7uxakx81kW+fSCnQUj8Ng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796415739;
	h=DMARC-Filter:DKIM-Signature:X-RG-SOPHOS:X-RG-VADE-SC:X-RG-VADE:
	 X-Originating-IP:X-RG-Env-Sender:X-RG-Rigid:X-RazorGate-Vade:
	 X-RazorGate-Vade-Verdict:X-RazorGate-Vade-Classification:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:References:From:
	 Content-Language:Autocrypt:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=QCEnumJaasyHQDdFIwMHH3FFK4HA2qL9Q0aw/hHXgJ0=;
	b=3MoG/6hwMQV/SXlZXnGbLzquCKxvGUktnxaX0Md1AStIn1f60p+4Evbl6FmBGhrgaCJH
	 gjhIvQ+wbVUtDg0rTYW36WHJ8+GCScE2MeiHCbryXuv+CarHe6SqyUD02qmB4I+ja0XJH
	 1Qg3+mAQHYzzUHCVTDKuMO49zAChiYB2I69ubxntn6AqX70XrnHoXVpkIKGoAVg34d1T6
	 +jKvSVYtVLDBCWiw3CCojjjK/Dt+1WZXwzcc4RZGJEcB0MxRAulEE75U+64uCRQIuAooi
	 8p3Uj1p/0EsII6UzLPald7A+ttUEHx+Tt+fXGFNJ1VKaH8TmJApAIX+CBOEAOfTOpLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bell.net;
	spf=pass smtp.mailfrom=bell.net;
	dkim=pass header.d=bell.net header.i=@bell.net header.a=rsa-sha256 header.s=selector1 header.b=lj6qQxjI;
	arc=none smtp.remote-ip=209.71.208.29
Received: from cmx-mtlrgo002.bell.net (mta-mtl-007.bell.net [209.71.208.29])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB626606A322
	for <linux-parisc@vger.kernel.org>; Fri,  4 Dec 2026 20:22:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB626606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bell.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bell.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bell.net header.i=@bell.net header.a=rsa-sha256 header.s=selector1 header.b=lj6qQxjI
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bell.net; s=selector1; t=1796415738; 
        bh=QCEnumJaasyHQDdFIwMHH3FFK4HA2qL9Q0aw/hHXgJ0=;
        h=Message-ID:Date:MIME-Version:Subject:To:References:From:In-Reply-To:Content-Type;
        b=lj6qQxjIpqSuxNlOPIGqPgJeCK6Jxx3FAPD3Xv5QjNkaoDv2G84vqwP3UZWhE9H8XwNyDbdxXFdmGTurEPkUwoe/XRXrOEE/Lr9+Inbr8g0wccjiyODVn7w9fhuRh0lkxTayITmuXBC7Ne6Sp8Ez7fCo9HCN+zTbQHSlXlXpu96k0HJece4eVYvhJfkAeeQN3ZNzawhjhceM8JxtksEz+OdXtO6t5e3DxwX1SQ5yQULHvaZyg9lJA0sobEofWwJgKELEOuDgg/KWgicK2x8FejG62O9qW0gdQKt9S63kN0/szTRu7dVIAAb5TlJfqcKke7d6o4UQQjvU4mm7xIKEfg==
X-RG-SOPHOS: Clean
X-RG-VADE-SC: 0
X-RG-VADE: Clean
X-RG-Env-Sender: dave.anglin@bell.net
X-RG-Rigid: 6ADAFE9202F9BDF5
X-RazorGate-Vade: dmFkZTENMDY4XulvfkKW1bpVABFa3uQylqt0SUXAXWndyCNnDNmtMBziBh4e/p6a4uQRf5T4E28PKRmtoKZiGzCUYQ3tDH7goeE+Y5RExk3y+BruKon4jdGwEvKBEcPIDFSkT5Lu2S98DKQBQqv6LDzDPLy7BWGDwIEpGjLoPQ2Jcih1Hw3hJDOTS0UQR2XoQKp7mUjJned3ztGaWAWS4FKKwQ1OxFcAUFhT9JBiCWJHCAAWVKJuvQCUh9BWLBSNkWts1L0MxvBdAcRh8buT5jQJIhnL39Yl5TO+6fXAwud59BQKLg/TpMByEWsZ++1cH4KiTdeW9piWMEdaz7d+XDU6R3g1NTnn9em3/xG/RSJ+gd67+EAACqfdjkI2zAkVZNxUWMcbyXLuz7a4DDHmqNKPj39DLeOiyTLhRTuyal/YtQg8NT5FgIiPnZwStAMbXtS4L3aujkPnJ8zgSWoKSXP9LFZ19gISj0wSarYgftfvnDUIL9XumALE1YDHNYYfx5S7Jw1Y+NNlwdSqmYUaAgfDXO7sR3QJ1AadxIRKw9br3P1jHcTXlLHm3l8rlps/em2YC6j122/KR+iopuXJVGyymO7X8Xv9IODl8g0/kh2h10NS3HDo5PcFiBBBg29WLgv/NeyZ7vI396lGbEw7ZyXdwRUFlfCNk1925gS8u9g6maZVoQ
X-RazorGate-Vade-Verdict: clean 0
X-RazorGate-Vade-Classification: clean
Received: from [192.168.2.49] (70.52.161.120) by cmx-mtlrgo002.bell.net (authenticated as dave.anglin@bell.net)
        id 6ADAFE9202F9BDF5; Fri, 4 Dec 2026 15:22:09 -0500
Message-ID: <0977d4b3-5a84-418a-8e85-fd12f10c42dd@bell.net>
Date: Fri, 4 Dec 2026 15:22:10 -0500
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
To: Helge Deller <deller@gmx.de>, linux-parisc@vger.kernel.org,
 Matt Turner <mattst88@gmail.com>
References: <20261126-parisc-cr16-smp-v1-1-fb8e1f730eca@gmail.com>
 <a57a5e11-8783-4c48-8473-1ad93063c6f8@bell.net>
 <352933bd-45f2-4201-8643-dab000f70e66@bell.net>
 <089383d0-c045-49e6-a880-7f7af15b9cd7@bell.net>
 <fe273cb9-43c8-4f3e-adf8-dc075f56b40e@gmx.de>
From: John David Anglin <dave.anglin@bell.net>
Content-Language: en-US
Autocrypt: addr=dave.anglin@bell.net; keydata=
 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
 T70V9SSrl2hiw38vRzsl
In-Reply-To: <fe273cb9-43c8-4f3e-adf8-dc075f56b40e@gmx.de>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On 2026-12-04 2:23 p.m., Helge Deller wrote:
> On 11/30/26 04:36, John David Anglin wrote:
>> Hi,
>>
>> One more data point on this rp3440 (4-core 800 MHz PA-8800): I measured the actual cross-CPU cr16
>> offset by pinning a loop across CPU 0 -> CPU N -> CPU 0 and taking the minimum round-trip sample:
>> CPU 1 vs CPU 0: offset = +799 ticks (+998.8 ns), min RTT = 150558 ticks (188.2 us)
>> CPU 2 vs CPU 0: offset = -1055 ticks (-1318.8 ns), min RTT = 139018 ticks (173.8 us)
>> CPU 3 vs CPU 0: offset = -497 ticks (-621.2 ns), min RTT = 150542 ticks (188.2 us)
>>
>> So on this SMP system, the cr16 counters across all four cores are aligned within ~1.3 microseconds
>> (down in the cross-core migration asymmetry noise), and the oscillator drift is only -4.626 ppm.
>> Downgrading cr16 to rating = 0 and CLOCK_SOURCE_UNSTABLE on SMP systems without a secondary 64-bit
>> platform counter throws away a 1.25 ns resolution clocksource that is synchronized to ~1 us across
>> cores, forcing a fallback to jiffies and breaking ntpd (which also keeps the PDC TOD clock updated
>> via 11-minute sync).
>>
>> Thus, if you don't have a local high-resolution clock source, it's pretty much a requirement to run
>> ntp or chrony to maintain clock synchronization.
> 
> So, how should we proceed with the patch? Apply it for stable?

Personally, I'm against it as it stands.  As I recall ntp works with jiffies at 1000 Hz but
that's not ideal for machines that build software all day.  So, I don't think we can mark the
clock source as CLOCK_SOURCE_UNSTABLE which forces jiffies mode.

> I think no existing physical machine has any other high-res clocksource beside
> the cr16 counters (although PAT firmware mentions the possibility to provide such clock).

Theoretically, it might be possible for users to add a GPS clock.  It might also be possible
to use PTP if there is a high-resolution clock on the LAN that the machine's on.

> Having ntp running is not a problem IMHO, as long as we don't get "time runs backwards"
> warnings, as can be seen on the debian buildd servers.

I've never seen a problem with this on mx3210 (rp3440) or atlas (c8000).  Strangely, I sometimes
see this near startup on c3750.  All machines run ntp.  "time runs backwards" messages can occur
if ntp loses sync.  I typically have local and remote machines in my ntp config.

> Maybe it's also a possibility to check how C8000 firmware synchronizes the cr16 clocks
> at startup and implement something similar in the kernel?

As I understand it, each CPU has a cr16 counter and all counters run from a common oscillator on
workstations and small servers.  Maybe on large servers, there is more than one oscillator.  At
startup, the OS reads the TOD clock and initializes cr16 on each CPU.  If the TOD clock is working
well, the drift should be small depending on the accuracy of the TOD clock.  If the clock battery
is dead, the same value might be read by all CPUs.  Maybe code should read TOD a couple of times
to check that it's working.  If TOD isn't working, CPUs could query CPU 0 for cr16 or maybe that's
better than having each CPU read TOD clock.?

Without ntp, etc, I don't know why the cr16 counters would diverge after they are initialized.
Maybe we should just use one counter?

On mx3210, the oscillator drift is less than 5 ppm.  This is a pretty good spec for a crystal oscillator.
Ethernet requires +/- 50 ppm.

Dave

> 
> Helge
> 
>  
>> Dave
>>
>> On 2026-11-29 9:17 p.m., John David Anglin wrote:
>>> Hi,
>>> Following up on my previous message: on my rp3440 (SMP), cr16 is the only hardware
>>> clocksource available (there is no 64-bit platform counter):
>>> $ cat /sys/devices/system/clocksource/clocksource0/available_clocksource
>>> cr16
>>>
>>> Marking clocksource_cr16 with CLOCK_SOURCE_UNSTABLE and rating = 0 on SMP forces
>>> the kernel to fall back to jiffies, which is too coarse for ntpd to discipline the
>>> clock (producing the ~320-750 ms offsets and ~400 ms jitter above).  After reverting
>>> this patch so cr16 remains the active clocksource, ntpd syncs cleanly with
>>> sub-millisecond offset and jitter:
>>>
>>> dave@mx3210:~/gnu/gcc/gcc$ ntpq
>>> ntpq> peers
>>>       remote           refid      st t when poll reach   delay   offset   jitter
>>> ===============================================================================
>>> +time13.nrc.ca   132.246.11.233   2 u   45   64  377  18.1744   0.1666   0.3055
>>> -s-216-232-132-1 216.232.132.102  2 u   52   64  377  59.3704   1.3913   0.3310
>>> *ntp1.yul.canix. .PTP.            1 u   52   64  377   5.2611  -0.2417   0.3823
>>> -s-216-232-132-1 .PPS.            1 u   52   64  377  59.9847   1.4720   0.8548
>>> +mctnnbsa45w-142 .PPS.            1 u   50   64  377  23.3632  -0.5432   0.6421
>>>
>>> Perhaps cr16 should only be marked unstable/downgraded on SMP if another higher-resolution
>>> clocksource is actually registered, rather than falling back to jiffies.
>>>
>>> Dave
>>>
>>> On 2026-11-29 8:44 p.m., John David Anglin wrote:
>>>> Hi,
>>>>
>>>> Did you check whether ntp syncs with this change?
>>>>
>>>> dave@mx3210:~/gnu/gcc/gcc$ ntpq
>>>> ntpq> peers
>>>>       remote           refid      st t when poll reach   delay   offset   jitter
>>>> ===============================================================================
>>>>   time.nrc.ca     132.246.11.233   2 u   10   64    1  16.9890 322.8841 415.8595
>>>>   time.cloudflare 10.70.8.36       3 u   10   64    1   3.9136 323.0037 422.1554
>>>>   time.cloudflare 10.70.8.36       3 u    9   64    1   3.9537 750.5569 411.6891
>>>>   ntp2.torix.ca   .PTP0.           1 u    8   64    1  23.8445 748.7844 294.9728
>>>>   zero.gotroot.ca 38.39.162.140    2 u    7   64    1  58.8008 758.6313 266.1229
>>>> ntpq> quit
>>>>
>>>> Dave
>>>>
>>>> On 2026-11-26 9:38 p.m., Matt Turner wrote:
>>>>> Commit 340233dcc016 ("parisc: Mark cr16 clock unstable on all SMP
>>>>> machines") stopped the kernel from using cr16 as its clocksource on SMP,
>>>>> because the cr16 interval timers of different CPUs are not synchronized.
>>>>> Commit b5ff52be8913 ("parisc: Convert to generic clockevents") moved the
>>>>> clocksource registration into time_init() and dropped that check, so
>>>>> SMP machines use cr16 for timekeeping again.
>>>>>
>>>>> On a C8000 with two PA-8900s, the cr16 timers of all four CPUs differ,
>>>>> by 0.5 seconds between the cores of one processor and by almost 3
>>>>> seconds across processors. With cr16 as the clocksource, time jumps
>>>>> backwards whenever a task moves to another CPU, and systemd-journald
>>>>> keeps rotating its journal with "Time jumped backwards".
>>>>>
>>>>> Register the clocksource from a device_initcall() again, once the
>>>>> secondary CPUs are online, and mark it unstable on SMP as before.
>>>>>
>>>>> Fixes: b5ff52be8913 ("parisc: Convert to generic clockevents")
>>>>> Cc: stable@vger.kernel.org # v6.12+
>>>>> Signed-off-by: Matt Turner <mattst88@gmail.com>
>>>>> ---
>>>>>   arch/parisc/kernel/time.c | 22 +++++++++++++++++++---
>>>>>   1 file changed, 19 insertions(+), 3 deletions(-)
>>>>>
>>>>> diff --git a/arch/parisc/kernel/time.c b/arch/parisc/kernel/time.c
>>>>> index 71c9d5426995..c14fb9002cdd 100644
>>>>> --- a/arch/parisc/kernel/time.c
>>>>> +++ b/arch/parisc/kernel/time.c
>>>>> @@ -229,7 +229,23 @@ void __init time_init(void)
>>>>>         /* check for free-running 64-bit platform counter */
>>>>>       parisc_find_64bit_counter();
>>>>> -
>>>>> -    /* register at clocksource framework */
>>>>> -    clocksource_register_hz(&clocksource_cr16, cr16_clock_freq);
>>>>>   }
>>>>> +
>>>>> +/*
>>>>> + * Registered once the secondary CPUs are up: time_init() runs before that,
>>>>> + * when num_online_cpus() is still 1.
>>>>> + */
>>>>> +static int __init init_cr16_clocksource(void)
>>>>> +{
>>>>> +    /* The cr16 interval timers are not synchronized across CPUs. */
>>>>> +    if (num_online_cpus() > 1 && !running_on_qemu) {
>>>>> +        clocksource_cr16.name = "cr16_unstable";
>>>>> +        clocksource_cr16.flags = CLOCK_SOURCE_UNSTABLE;
>>>>> +        clocksource_cr16.rating = 0;
>>>>> +    }
>>>>> +
>>>>> +    clocksource_register_hz(&clocksource_cr16, cr16_clock_freq);
>>>>> +
>>>>> +    return 0;
>>>>> +}
>>>>> +device_initcall(init_cr16_clocksource);
>>>>>
>>>>> ---
>>>>> base-commit: 9437ee8b6cf607e883b36e44bd755968daaebd48
>>>>> change-id: 20261126-parisc-cr16-smp-c6327c4c178e
>>>>>
>>>>> Best regards,
>>>>> -- 
>>>>> Matt Turner <mattst88@gmail.com>
>>>>
>>>>
>>>
>>>
>>
>>
> 


-- 
John David Anglin  dave.anglin@bell.net
